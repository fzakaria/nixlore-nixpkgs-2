From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zeyple: init at cc125b7
Date: Mon, 20 Mar 2023 20:52:41 +0000
Message-ID: <163082.rc1142665620@nixpkgs.nixlore.dev>
In-Reply-To: <163082.patch.a375b000a673@nixpkgs.nixlore.dev>
References: <163082@nixpkgs.nixlore.dev> <163082.patch.a375b000a673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163082#discussion_r1142665620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/zeyple.nix b/nixos/modules/services/mail/zeyple.nix
> @@ -0,0 +1,125 @@
> [...]
> +let
> +  cfg = config.services.zeyple;
> +  ini = pkgs.formats.ini { };
> +
> +  gpgHome = pkgs.runCommand "zeyple-gpg-home" { } ''
> +    mkdir -p $out
> +    for file in ${lib.concatStringsSep " " cfg.keys}; do
> +      ${config.programs.gnupg.package}/bin/gpg --homedir="$out" --import "$file"

Does this try to use gpg-agent? If so setting --homedir will not use our gpg agent.
