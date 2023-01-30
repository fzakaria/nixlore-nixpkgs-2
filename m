From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: 0.11.2 -> 1.0.2
Date: Mon, 30 Jan 2023 14:39:22 +0000
Message-ID: <203236.rc1090710887@nixpkgs.nixlore.dev>
In-Reply-To: <203236.patch.12db8314d734@nixpkgs.nixlore.dev>
References: <203236@nixpkgs.nixlore.dev> <203236.patch.12db8314d734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203236#discussion_r1090710887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
> @@ -60,15 +42,17 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +      # Replace binary paths
> +      sed -i "s#build/bdist.*/wheel/fail2ban.*/scripts/#$out/bin/#g" $out/lib/systemd/system/fail2ban.service
> +      # Delete creating the runtime directory, systemd does that
> +      sed -i "/ExecStartPre/d" $out/lib/systemd/system/fail2ban.service
> +
>        # see https://github.com/NixOS/nixpkgs/issues/4968
>        rm -r "${sitePackages}/etc"
>      '' + lib.optionalString stdenv.isLinux ''

meta.platforms is redundant, buildPythonApplication is doing that already
