From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: Fix for darwin
Date: Wed, 10 Nov 2021 10:45:15 +0000
Message-ID: <145253.rc746467080@nixpkgs.nixlore.dev>
In-Reply-To: <145253.patch.be26c8471a7a@nixpkgs.nixlore.dev>
References: <145253@nixpkgs.nixlore.dev> <145253.patch.be26c8471a7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145253#discussion_r746467080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
> @@ -47,7 +47,7 @@ python3.pkgs.buildPythonApplication rec {
>      in
>      ''
>        # see https://github.com/NixOS/nixpkgs/issues/4968
> -      rm -r ${sitePackages}/etc ${sitePackages}/usr
> +      rm -rf ${sitePackages}/etc ${sitePackages}/usr

If one of those directories does not exit on darwin we should rather make this conditional rather than adding -f and ignore the failure.
