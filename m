From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tessen: refactor manpage installation
Date: Wed, 31 Aug 2022 22:48:29 +0000
Message-ID: <189153.rc960083950@nixpkgs.nixlore.dev>
In-Reply-To: <189153.rc960076538@nixpkgs.nixlore.dev>
References: <189153@nixpkgs.nixlore.dev> <189153.rc960076538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189153#discussion_r960083950
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tessen/default.nix b/pkgs/tools/security/tessen/default.nix
> @@ -32,6 +33,8 @@ stdenvNoCC.mkDerivation rec {
>    '';
> 
>    postInstall = ''
> +    scdoc < man/tessen.1.scd > man/tessen.1
> +    scdoc < man/tessen.5.scd > man/tessen.5
>      installManPage man/*

They're left-overs, I didn't delete them after doing `scdoc` here... or maybe I should `installManPage` only the 2 files?
I'll just use `installManPage man/*.{1,5}` instead, i suppose.
