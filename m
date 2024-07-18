From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pkg/swiftlint
Date: Thu, 18 Jul 2024 17:59:47 +0000
Message-ID: <250032.rc1683272782@nixpkgs.nixlore.dev>
In-Reply-To: <250032.patch.c280d51d4333@nixpkgs.nixlore.dev>
References: <250032@nixpkgs.nixlore.dev> <250032.patch.c280d51d4333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250032#discussion_r1683272782
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/swiftlint/default.nix b/pkgs/development/tools/swiftlint/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -m755 -D ./swiftlint-${version}-macos/bin/swiftlint $out/bin/swiftlint
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool to enforce Swift style and conventions";

`meta.description` should not start with a definite or indefinite article (see [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes))
```suggestion
    description = "Tool to enforce Swift style and conventions";
```
