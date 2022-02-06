From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sun, 06 Feb 2022 20:40:31 +0000
Message-ID: <143134.rc800230466@nixpkgs.nixlore.dev>
In-Reply-To: <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r800230466
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -0,0 +1,335 @@
> [...]
> +            example = "[::1]:389";
> +            default = "";
> +            type = lib.types.str;
> +          };
> +          origin = lib.mkOption {
> +            description = "The origin of your kanidm instance. Must have https as protocol.";
> +            example = "https://idm.example.org";
> +            type = lib.types.str;

```suggestion
            type = lib.types.strMatching "^https://.*";
```

We can enforce the protocol with a construction like this.
