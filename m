From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nfs-ganesha: init at 3.3
Date: Fri, 10 Jul 2020 21:30:19 +0000
Message-ID: <92813.rc453085871@nixpkgs.nixlore.dev>
In-Reply-To: <92813.rc453077404@nixpkgs.nixlore.dev>
References: <92813@nixpkgs.nixlore.dev> <92813.rc453077404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92813#discussion_r453085871
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfs-ganesha/default.nix b/pkgs/servers/nfs-ganesha/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "nfs-ganesha";
> +    repo = "nfs-ganesha";
> +    rev = "V${version}";
> +    sha256 = "1w48rqrbqah0hnirvjdz8lyr9ah8b73j3cgsppb04gnrmpssgmb6";
> +  };
> +
> +  patches = [ ./sysstatedir.patch ];

Problem is that `@SYSSTATEDIR@` contains the prefix, which is used here for the pid file (that should maybe be runstatedir?) as well as for /var/lib. On anything else than nix/NixOS that might actually be OK. However, for us this means that the daemon tries to create files in the nix store.
