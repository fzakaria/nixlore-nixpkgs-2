From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backend: deprecate phases
Date: Wed, 30 Mar 2022 05:07:54 +0000
Message-ID: <161548.rc838122167@nixpkgs.nixlore.dev>
In-Reply-To: <161548.patch.ff4d8134a2ec@nixpkgs.nixlore.dev>
References: <161548@nixpkgs.nixlore.dev> <161548.patch.ff4d8134a2ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161548#discussion_r838122167
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/config.nix b/pkgs/applications/graphics/sane/config.nix
> @@ -35,7 +35,9 @@ installSanePath = path: ''
>  in
>  stdenv.mkDerivation {
>    name = "sane-config";
> -  phases = "installPhase";
> +  dontUnpack = true;
> +  dontPatch = true;

Why are the patch and fixup phases disabled? There should be no harm in keeping those, no? Fixup in particular seems important to run.
