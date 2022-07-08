From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] streamdeck-ui: init at 2.0.4
Date: Fri, 08 Jul 2022 18:43:21 +0000
Message-ID: <177240.rc917060813@nixpkgs.nixlore.dev>
In-Reply-To: <177240.patch.38cc2b70ef3a@nixpkgs.nixlore.dev>
References: <177240@nixpkgs.nixlore.dev> <177240.patch.38cc2b70ef3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177240#discussion_r917060813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +          comment = "UI for the Elgato Stream Deck";
> +          categories = [ "Utility" ];
> +          noDisplay = true;
> +        });
> +    in
> +      ''
> +        mkdir -p "$out/etc/udev/rules.d"
> +        cp ${writeText udevRulesName udevRules} $out/etc/udev/rules.d/${udevRulesName}

```suggestion
        cp ${writeText "70-streamdeck.rules" udevRules} $out/etc/udev/rules.d/70-streamdeck.rules
```
