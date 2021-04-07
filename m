From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitoring-plugins: 2.2.0 -> 2.3.0
Date: Wed, 07 Apr 2021 08:18:49 +0000
Message-ID: <118716.rc608440708@nixpkgs.nixlore.dev>
In-Reply-To: <118716.patch.18646d4cce70@nixpkgs.nixlore.dev>
References: <118716@nixpkgs.nixlore.dev> <118716.patch.18646d4cce70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118716#discussion_r608440708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/plugins/default.nix b/pkgs/servers/monitoring/plugins/default.nix
> @@ -1,86 +1,117 @@
> [...]
>    # syntax is totally impure, because it runs an actual ping to
>    # localhost (which won't work for ping6 if IPv6 support isn't
>    # configured on the build machine).
> -  preConfigure= ''
> +  postPatch = ''
>      substituteInPlace po/Makefile.in.in \
> -      --replace /bin/sh ${stdenv.shell}
> +      --replace /bin/sh ${runtimeShell}

/bin/sh should be available and a symlink to bash.
