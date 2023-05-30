From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maddy: 0.6.3 -> 0.7.0
Date: Tue, 30 May 2023 09:23:56 +0000
Message-ID: <234930.rc1209995752@nixpkgs.nixlore.dev>
In-Reply-To: <234930.patch.63f73b3295d1@nixpkgs.nixlore.dev>
References: <234930@nixpkgs.nixlore.dev> <234930.patch.63f73b3295d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234930#discussion_r1209995752
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -335,12 +335,13 @@ in {
>        };
>  
>        secrets = lib.mkOption {
> -        type = lib.types.path;
> +        type = with types; listOf path;

Thinking about it, that way we break backwards compatibility with setups that use the old style of config declaration (blocking(?) backportability).
That way we can keep compatibility:
```suggestion
        type = with types; (either (nullOr path) (listOf path)) // {
          description = "list of path";
        };
        apply = x: if isList x then x else singleton (warn "Passing a single path to `services.maddy.secrets' is deprecated. Please pass a list of paths instead." x);
```
