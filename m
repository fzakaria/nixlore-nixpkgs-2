From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Wed, 09 Feb 2022 17:19:36 +0000
Message-ID: <158034.rc802909052@nixpkgs.nixlore.dev>
In-Reply-To: <158034.rc802377834@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev> <158034.rc802377834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#discussion_r802909052
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/wordlist.nix b/nixos/modules/misc/wordlist.nix
> @@ -0,0 +1,65 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf config.environment.wordlist.enable {
> +    environment.variables =
> +      lib.mapAttrs
> +        (name: value: builtins.toString (processList "wordlist-${name}" value))

Fair enough!  I will make that change.  I do call out this behavior in the documentation of this version.  However, I can see how it would be pathological in the general case.  I'll just copy everything into its own place in the nix store.
