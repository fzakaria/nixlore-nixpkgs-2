From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Wed, 09 Feb 2022 17:26:19 +0000
Message-ID: <158034.rc802915424@nixpkgs.nixlore.dev>
In-Reply-To: <158034.rc802377834@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev> <158034.rc802377834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#discussion_r802915424
X-GitHub-Login: pennae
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

it's okay to have this behaviour if the user put a stringy path into the config (eg `[ "/etc/words" ]` or so). using path literals should always copy the referenced file into the store though, since that's what's generally expected to happen when using path literals. :)
