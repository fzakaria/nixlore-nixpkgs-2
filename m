From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sun, 04 Jul 2021 22:01:31 +0000
Message-ID: <119719.rc663562003@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc623494575@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc623494575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r663562003
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,273 @@
> [...]
> +        SECRET_KEY = f.readline().rstrip()
> +
> +    ${cfg.seahubExtraConf}
> +  '';
> +
> +  seafRoot = "/var/lib/seafile"; # hardcode it due to dynamicuser
> +  ccnetDir = "${seafRoot}/ccnet";
> +  dataDir = "${seafRoot}/data";

It might still make sense in the case when you want to keep the application state, DB, and configs on a small but fast disk, while putting all the large stored data files onto a cheaper, larger, but slower medium.

But as I as I see that this wasn't even decoupled in my initial packaging approach, I'm okay to move forward with this even without splitting paths up.
