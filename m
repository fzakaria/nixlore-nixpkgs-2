From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 11:23:49 +0000
Message-ID: <212328.rc1085149138@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085149138
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/default.nix b/pkgs/development/libraries/flutter-engine/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "debug"
> +    "profile"
> +    "release"
> +    "jit_release"
> +  ]);
> +in stdenvNoCC.mkDerivation {
> +  pname = "flutter-engine";
> +  inherit version;

maybe use the short git hash

```nix
{
version = builtins.substring 0 7 version;
```
