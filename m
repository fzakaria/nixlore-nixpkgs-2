From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Mon, 07 Feb 2022 07:55:27 +0000
Message-ID: <158034.rc800389107@nixpkgs.nixlore.dev>
In-Reply-To: <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev> <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#discussion_r800389107
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/wordlist.nix b/nixos/modules/misc/wordlist.nix
> @@ -0,0 +1,116 @@
> [...]
> +in
> +{
> +  options = {
> +    environment.wordlist = {
> +      enable = mkEnableOption "wordlist environment variables.";
> +
> +      lists = mkOption {
> +        type = types.nonEmptyListOf ( specType );

```suggestion
        type = types.attrsOf specType;
```
and change `specType` to be only the type of its `source option. the same env var being specified twice in this list would lead to surprising behaviour, where the later definition *replaces* the previous definition instead of being merged with it.
