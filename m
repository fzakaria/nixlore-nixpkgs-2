From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Wed, 09 Feb 2022 08:17:41 +0000
Message-ID: <158034.rc802377834@nixpkgs.nixlore.dev>
In-Reply-To: <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev> <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#discussion_r802377834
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

we shouldn't write reviews so close to bedtime :sweat: `toString` is of course not sufficient because paths don't have context, so `toString ./list == "/path/to/the/list"` and nothing is copied into the store. we actually need
```suggestion
        (name: value: "${processList "wordlist-${name}" value}")
```
to copy contents of path literals into the store so that all users can access them. in fact we may even want to use `concatText` in all cases, even lists of length 1, because that doesn't require us keeping the full scowl package around: the word list gets copied out during system build, and scowl can be GCd afterwards to get rid of parts of it that aren't actually in use.
