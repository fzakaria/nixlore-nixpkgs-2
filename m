From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/molly-brown: init
Date: Sat, 18 Jul 2020 13:57:37 +0000
Message-ID: <92220.rc456792612@nixpkgs.nixlore.dev>
In-Reply-To: <92220.patch.9687fcb8afb4@nixpkgs.nixlore.dev>
References: <92220@nixpkgs.nixlore.dev> <92220.patch.9687fcb8afb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92220#discussion_r456792612
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/molly-brown.nix b/nixos/modules/services/web-servers/molly-brown.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +  settingsType = with types;
> +    attrsOf (oneOf [
> +      int
> +      str
> +      (listOf str)
> +      (attrsOf (oneOf [ int str (listOf str) (attrsOf str) ]))
> +    ]);

```suggestion
  settingsType = with types;
    attrsOf (oneOf [
      int
      str
      (listOf str)
      (attrsOf (oneOf [ int str (listOf str) (attrsOf str) ]))
    ]) // { description = "molly-brown settings type (attribute set of .... <insert better description than what would be automatically generated>"; };
```
If you build the manual and take a look I'm sure this will look terrible. You can provide a better description of what the user is expected to put in here.
