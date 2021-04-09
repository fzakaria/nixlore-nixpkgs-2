From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Fri, 09 Apr 2021 12:30:55 +0000
Message-ID: <113244.rc610587683@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r610587683
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/sourcehut.xml b/nixos/modules/services/misc/sourcehut/sourcehut.xml
> @@ -0,0 +1,114 @@
> [...]
> +        "sr.ht".environment = "production";
> +        global-domain = "${fqdn}";
> +        origin = "https://${fqdn}";
> +        # Produce keys with srht-keygen.
> +        secret-key= "SECRET";
> +        network-key = "SECRET";
> +        service-key = "SECRET";
> +        private-key= "SECRET";

I think this example's `settings` is not up to date with sourcehut. It triggers type errors like:
```
error: A definition for option `services.sourcehut.settings.global-domain' is not of type `attribute set of INI atom (null, bool, int, float or string)s'.
error: A definition for option `services.sourcehut.settings.network-key' is not of type `attribute set of INI atom (null, bool, int, float or string)s'.
etc
- In `/home/thibaut/workspace/sourcehut/sourcehut.thibautmarty.fr/services/master.nix': "SECRET"
```
And assertions errors. The code in `default.nix` shows that these parameters should go into INI sections like "sr.ht", webhooks, etc.

I think the manual should either show a correct example (which can be hard since Sourcehut is in alpha) or no example at all and refer to upstream's documentation.
