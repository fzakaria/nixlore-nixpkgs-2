From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: 0.2.1 -> 0.2.2
Date: Thu, 20 May 2021 10:33:24 +0000
Message-ID: <123781.rc635978905@nixpkgs.nixlore.dev>
In-Reply-To: <123781.rc635974320@nixpkgs.nixlore.dev>
References: <123781@nixpkgs.nixlore.dev> <123781.rc635974320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123781#discussion_r635978905
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/boundary/default.nix b/pkgs/tools/networking/boundary/default.nix
> @@ -18,9 +18,9 @@ stdenv.mkDerivation rec {
>        };
>      in
>      fetchsrc version {

The function was originally defined outside of the `stdenv.mkDerivation` until I was asked to move it inside so it needed to be passed version and I thought it was quite readable that way: https://github.com/NixOS/nixpkgs/blob/29bf7e2b89110dfaa0821a432228cdea316cc793/pkgs/tools/networking/boundary/default.nix

I can just remove the version part but I'm not sure what to do for the sha256:

```
src =
    let
      inherit (stdenv.hostPlatform) system;
      suffix = {
        x86_64-linux = "linux_amd64";
        aarch64-linux = "linux_arm64";
        x86_64-darwin = "darwin_amd64";
      }.${system} or (throw "Unsupported system: ${system}");
      fetchsrc = s: fetchzip {
        url = "https://releases.hashicorp.com/boundary/${version}/boundary_${version}_${suffix}.zip";
        sha256 = s.${system};
      };
    in
    fetchsrc {
      x86_64-linux = "sha256-K9WlOS9pRhBcoGaSZ3AhbGoTfKUrn4SDq50x6wnIib8=";
      aarch64-linux = "sha256-BRm0Hy9vuxZSYINrPIMwl2UGZdWTSixLT8EJ1OzCGMg=";
      x86_64-darwin = "sha256-pinmzz6GbQWAj3Ut/IB2o75w8X+CS2tXhE6nekYO4vc=";
    };
```

LMK what you suggest :)
