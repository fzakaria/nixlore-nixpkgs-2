From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 03 Apr 2021 02:35:15 +0000
Message-ID: <113244.rc606604915@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc605450404@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc605450404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r606604915
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/service.nix b/nixos/modules/services/misc/sourcehut/service.nix
> @@ -0,0 +1,66 @@
> [...]
> +    User = user;
> +    Group = user;
> +    Restart = "always";
> +    WorkingDirectory = statePath;
> +  } // (if (cfg.statePath == "/var/lib/sourcehut/${serviceDrv.pname}") then {
> +          StateDirectory = [ "sourcehut/${serviceDrv.pname}" ];
> +        } else {})
> +  ;

Don't use `//` on `serviceConfig`, go for `mkMerge` like my example shows. That should solve your problem.
