From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nar-serve: init at 0.3.0
Date: Mon, 17 Aug 2020 12:45:14 +0000
Message-ID: <95420.rc471452924@nixpkgs.nixlore.dev>
In-Reply-To: <95420.patch.d15ece8a7098@nixpkgs.nixlore.dev>
References: <95420@nixpkgs.nixlore.dev> <95420.patch.d15ece8a7098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95420#discussion_r471452924
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nar-serve.nix b/nixos/modules/services/networking/nar-serve.nix
> @@ -0,0 +1,57 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.nar-serve = {
> +      description = "serve NAR file content with a webserver";

```suggestion
      description = "NAR Server";
```

Systemd service descriptions are used in "Starting" messages, so they they need to be short phrases (otherwise you get messages like "Starting serve NAR file content with a webserver" which is not grammatical).
