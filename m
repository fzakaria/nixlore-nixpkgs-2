From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Fri, 09 Apr 2021 12:31:55 +0000
Message-ID: <113244.rc610588224@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r610588224
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -0,0 +1,203 @@
> [...]
> +          assertion = with cfgIni."sr.ht"; service-key != null && stringLength service-key == 64;
> +          message = "sr.ht's service key must be defined and of a 64 byte length.";
> +        }
> +
> +        # Is it always 44 characters...? At least from the times I've generated one...
> +        {
> +          assertion = with cfgIni.webhooks; private-key != null && stringLength private-key == 44;
> +          message = "The webhook's private key must be defined.";

```suggestion
          message = "The webhook's private key must be defined and of a 44 byte length."
```
