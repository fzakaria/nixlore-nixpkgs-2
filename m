From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: 0.2.1 -> 0.2.2
Date: Thu, 20 May 2021 10:51:59 +0000
Message-ID: <123781.rc635991376@nixpkgs.nixlore.dev>
In-Reply-To: <123781.rc635974320@nixpkgs.nixlore.dev>
References: <123781@nixpkgs.nixlore.dev> <123781.rc635974320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123781#discussion_r635991376
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/boundary/default.nix b/pkgs/tools/networking/boundary/default.nix
> @@ -18,9 +18,9 @@ stdenv.mkDerivation rec {
>        };
>      in
>      fetchsrc version {

```
src =
    let
      inherit (stdenv.hostPlatform) system;
      suffix = {
        x86_64-linux = "linux_amd64";
        aarch64-linux = "linux_arm64";
        x86_64-darwin = "darwin_amd64";
      }.${system} or (throw "Unsupported system: ${system}");
      sha256 = {
        x86_64-linux = "sha256-K9WlOS9pRhBcoGaSZ3AhbGoTfKUrn4SDq50x6wnIib8=";
        aarch64-linux = "sha256-BRm0Hy9vuxZSYINrPIMwl2UGZdWTSixLT8EJ1OzCGMg=";
        x86_64-darwin = "sha256-pinmzz6GbQWAj3Ut/IB2o75w8X+CS2tXhE6nekYO4vc=";
      }.${system} or (throw "Unsupported system: ${system}");
    in
    fetchzip {
      url = "https://releases.hashicorp.com/boundary/${version}/boundary_${version}_${suffix}.zip";
      inherit sha256;
    };
```

Something like this?
I've applied the shas and then inlined `fetchsrc`.
I've also duplicated the error message, so that it doesn't depend on the order of evaluation.
