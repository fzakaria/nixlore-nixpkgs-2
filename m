From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pikchr: enable tcl support (and related stuff)
Date: Thu, 19 Jan 2023 14:08:04 +0000
Message-ID: <211550.rc1081312096@nixpkgs.nixlore.dev>
In-Reply-To: <211550.patch.7f0ebaecd107@nixpkgs.nixlore.dev>
References: <211550@nixpkgs.nixlore.dev> <211550.patch.7f0ebaecd107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211550#discussion_r1081312096
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pikchr/default.nix b/pkgs/tools/graphics/pikchr/default.nix
> @@ -18,14 +19,29 @@ stdenv.mkDerivation {
> [...]
> +
> +  buildInputs = [
> +    tcl
> +  ];
> +
>    makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
>  
> +  buildFlags = [ "pikchr" ] ++ lib.optional (tcl != null) "piktcl";

```suggestion
  buildFlags = [ "pikchr" ] ++ lib.optional enableTcl "piktcl";
```
