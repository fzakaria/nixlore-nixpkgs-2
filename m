From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata: 1.0.5 -> 1.0.6
Date: Tue, 02 Aug 2022 19:54:15 +0000
Message-ID: <184522.rc935972522@nixpkgs.nixlore.dev>
In-Reply-To: <184522.patch.a5d4c197c0b0@nixpkgs.nixlore.dev>
References: <184522@nixpkgs.nixlore.dev> <184522.patch.a5d4c197c0b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184522#discussion_r935972522
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/kanata.nix b/nixos/modules/services/hardware/kanata.nix
> @@ -72,18 +82,21 @@ let
>      serviceConfig = {
>        ExecStart = ''
>          ${cfg.package}/bin/kanata \
> -          --cfg ${mkConfig name keyboard}
> +          --cfg ${mkConfig name keyboard} \
> +          --symlink-path ''${RUNTIME_DIRECTORY}/${name} \
> +          ${keyboard.extraArgs}

these must be escaped, eg with `escapeSystemdExecArgs`
