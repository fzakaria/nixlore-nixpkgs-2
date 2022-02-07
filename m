From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Mon, 07 Feb 2022 07:51:14 +0000
Message-ID: <158034.rc800386636@nixpkgs.nixlore.dev>
In-Reply-To: <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev> <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#discussion_r800386636
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/wordlist.nix b/nixos/modules/misc/wordlist.nix
> @@ -0,0 +1,116 @@
> [...]
> +  options = {
> +    envVar = mkOption {
> +      type = types.nonEmptyStr;
> +    };
> +
> +    source = mkOption {
> +      type = types.oneOf [
> +        types.str

```suggestion
        types.path
```
you're expecting paths here, not arbitrary strings. (wouldn't even give the option of providing an untagged entry here. with nix path literals it's easy enough to make *every* entry here a path, and if someone really wants to provide an inline wordlist it's very easy to apply `builtins.toFile` to the list.)
