From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: flatten at the top-level, use meta.platforms
Date: Sat, 17 Jun 2023 09:19:26 +0000
Message-ID: <238117.rc1233008146@nixpkgs.nixlore.dev>
In-Reply-To: <238117.patch.db5c7e86fd0e@nixpkgs.nixlore.dev>
References: <238117@nixpkgs.nixlore.dev> <238117.patch.db5c7e86fd0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238117#discussion_r1233008146
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
> @@ -103,84 +92,102 @@ let
> [...]
> +          "The cross-platform virtual machine for Squeak, Pharo, Cuis, and Newspeak.";
> +        mainProgram = finalAttrs.scriptName;
>          homepage = "https://opensmalltalk.org/";
>          license = with lib.licenses; [ mit ];
> -        maintainers = with lib.maintainers; [ jakewaksbaum ];
> -        platforms = [ stdenv.targetPlatform.system ];
> +        maintainers = with lib.maintainers; [ jakewaksbaum ehmry ];
> +        inherit platforms;

Here `platforms` is set to `builtins.attrNames platforms` of the platforms define later at the VM.
