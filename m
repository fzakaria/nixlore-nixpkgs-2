From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deadbeef 1.8.4 -> 1.9.1
Date: Tue, 28 Jun 2022 14:12:28 +0000
Message-ID: <173484.rc908535223@nixpkgs.nixlore.dev>
In-Reply-To: <173484.patch.ad892591a583@nixpkgs.nixlore.dev>
References: <173484@nixpkgs.nixlore.dev> <173484.patch.ad892591a583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173484#discussion_r908535223
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/swift-corelibs-libdispatch/default.nix b/pkgs/development/libraries/swift-corelibs-libdispatch/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +in (overrideCC stdenv clang).mkDerivation {
> +  pname = "swift-corelibs-libdispatch";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "apple";
> +    repo = "swift-corelibs-libdispatch";
> +    rev = version;

and

```suggestion
    rev = "swift-${version}-RELEASE";
```

otherwise `builtins.parseDrvName` will parse the name as `swift-corelibs-libdispatch-swift` `5.5-RELEASE`.
