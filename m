From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: Make postInstall delete conditional
Date: Thu, 11 Nov 2021 12:20:58 +0000
Message-ID: <145375.rc747453690@nixpkgs.nixlore.dev>
In-Reply-To: <145375.patch.8622d7dc11f1@nixpkgs.nixlore.dev>
References: <145375@nixpkgs.nixlore.dev> <145375.patch.8622d7dc11f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145375#discussion_r747453690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
> @@ -47,7 +47,12 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>        # see https://github.com/NixOS/nixpkgs/issues/4968
> -      rm -rf ${sitePackages}/etc ${sitePackages}/usr
> +      if [ -e "${sitePackages}/etc" ]; then
> +        rm -r "${sitePackages}/etc"
> +      fi
> +      if [ -e "${sitePackages}/usr" ]; then
> +        rm -r "${sitePackages}/usr"
> +      fi

I think I described myself wrong. I was more thinking about doing this conditional based on stdenv.isLinux/stdenv.isDarwin.
