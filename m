From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 30 Mar 2021 17:04:13 +0000
Message-ID: <113244.rc604278371@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.609d7f3706b2@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.609d7f3706b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r604278371
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/meta.nix b/nixos/modules/services/misc/sourcehut/meta.nix
> @@ -0,0 +1,215 @@
> [...]
> +          assertion = with cfgIni."meta.sr.ht::billing"; enabled == "yes" -> (stripe-public-key != null && stripe-secret-key != null);
> +          message = "If meta.sr.ht::billing is enabled, the keys should be defined.";
> +        }
> +      ];
> +
> +    users = {
> +      users = {
> +        "${user}" = {

```suggestion
        ${user} = {
```
and a couple more times
