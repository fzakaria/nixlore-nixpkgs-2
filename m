From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sun, 04 Apr 2021 08:57:02 +0000
Message-ID: <113244.rc606770777@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc605450404@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc605450404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r606770777
X-GitHub-Login: tomberek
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

Still don't seem to be able to make this work.
