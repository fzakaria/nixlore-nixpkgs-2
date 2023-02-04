From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: add manpages to output
Date: Sat, 04 Feb 2023 12:04:39 +0000
Message-ID: <210300.rc1096528100@nixpkgs.nixlore.dev>
In-Reply-To: <210300.rc1096526458@nixpkgs.nixlore.dev>
References: <210300@nixpkgs.nixlore.dev> <210300.rc1096526458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210300#discussion_r1096528100
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
> @@ -71,6 +76,8 @@ python3.pkgs.buildPythonApplication rec {
>      ''
>        # see https://github.com/NixOS/nixpkgs/issues/4968
>        rm -r "${sitePackages}/etc"
> +
> +      installManPage man/fail2ban.1 man/jail.conf.5 man/fail2ban-{client,server,regex,python,testcases}.1

Seems like all manpages are consistently named throughout the previous versions and not all of the versions have the same files so this seems a better way to get the manpages into the output. Although I went with `man/*.[1-9]` as the glob to make it clearer in the code.
