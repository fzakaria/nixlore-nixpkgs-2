From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 5.3.3 -> 6.2.0
Date: Wed, 10 Mar 2021 09:38:46 +0000
Message-ID: <99304.rc591276670@nixpkgs.nixlore.dev>
In-Reply-To: <99304.rc530658702@nixpkgs.nixlore.dev>
References: <99304@nixpkgs.nixlore.dev> <99304.rc530658702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99304#discussion_r591276670
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -9,24 +10,29 @@
> [...]
> -  nativeBuildInputs = [ go ];
> +  nativeBuildInputs = [ go redo-apenwarr ];
>  
> -  preConfigure = ''
> +  buildPhase = ''
>      export GOCACHE=$PWD/.cache
> +    export CFGPATH=/etc/nncp.hjson
> +    export SENDMAIL=/run/wrappers/bin/sendmail # just a default value for generated config file

 I changed it to plain "sendmail", which is portable. And sending mail is optional and not a dependency. The generated config file is to be edited by the user anyway.
