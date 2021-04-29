From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Thu, 29 Apr 2021 23:15:07 +0000
Message-ID: <119719.rc623466743@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc619719617@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc619719617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r623466743
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,276 @@
> [...]
> +    };
> +  };
> +
> +  ###### Implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.etc."seafile/ccnet.conf".source = ccnetConf;

I also thought about whether using the global environment of `/etc` just feels wrong & against the priniples of NixOS, or whether it also has some real disadvantages I can think of.
When putting all config files into `/etc`, it is only possible to run a single instance of the seafile service module at the same machine. While I'm not sure whether this is a commonly used scenario, achieving proper decoupling of multiple service instances is easily achievable here by putting all state and config into a configurable directory. No matter how relevant in practice, that's a good design principle anyways.
What @aanderse probably meant in his comment was the possibility of directly specifying the full path to the config file as an arument to seafile's start scripts, like done for multiple other services.
