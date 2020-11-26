From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 5.3.3 -> 6.2.0
Date: Thu, 26 Nov 2020 09:02:49 +0000
Message-ID: <99304.rc530870941@nixpkgs.nixlore.dev>
In-Reply-To: <99304.rc515517881@nixpkgs.nixlore.dev>
References: <99304@nixpkgs.nixlore.dev> <99304.rc515517881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99304#discussion_r530870941
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -9,24 +10,28 @@
> [...]
> -  nativeBuildInputs = [ go ];
> +  nativeBuildInputs = [ go redo-apenwarr ];
>  
> -  preConfigure = ''
> +  buildPhase = ''
>      export GOCACHE=$PWD/.cache
> +    export CFGPATH=/etc/nncp.hjson
> +    export SENDMAIL=/run/wrappers/bin/sendmail

what's the solution?
- keep upstream /usr/sbin/sendmail, or
- set it to /run/wrappers/bin/sendmail which only works on NixOS, or
- pull in a not-needed and maybe bloated and unconfigured MTA dependency?

Also I must note this is not the main topic of this PR and the path is already there.
