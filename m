From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Thu, 01 Apr 2021 07:56:24 +0000
Message-ID: <113244.rc605450404@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.a2b5a4697d6d@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.a2b5a4697d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r605450404
X-GitHub-Login: dotlambda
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

```suggestion
  } // (lib.optionalAttrs (cfg.statePath == "/var/lib/sourcehut/${serviceDrv.pname}") {
    StateDirectory = [ "sourcehut/${serviceDrv.pname}" ];
  };
```
