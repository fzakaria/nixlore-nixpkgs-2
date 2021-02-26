From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deemix: init at 2.0.16
Date: Fri, 26 Feb 2021 18:15:56 +0000
Message-ID: <108942.rc583828100@nixpkgs.nixlore.dev>
In-Reply-To: <108942.rc554565091@nixpkgs.nixlore.dev>
References: <108942@nixpkgs.nixlore.dev> <108942.rc554565091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108942#discussion_r583828100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-py/default.nix b/pkgs/development/python-modules/deezer-py/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  doCheck = false; # tcp: protocol not found
> +
> +  meta = with lib; {
> +    description = "A wrapper for all Deezer's APIs";
> +    homepage = "https://git.rip/RemixDev/deezer-py";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ luc65r ];
> +    platforms = platforms.all;

It can't be set to platforms.all here because go, python or rust do not support platforms.all which would create a lot of packages with dependencies which are not available. Please remove it.

Also if people just take any random package which is not using the same wrapper as their package they are doing something wrong. You should choose a package as a template which is using the same language and wrapper as your package.
