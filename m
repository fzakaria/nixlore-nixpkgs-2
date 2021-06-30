From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pufferpanel: init at 2.2.0
Date: Wed, 30 Jun 2021 21:33:33 +0000
Message-ID: <128243.rc661826165@nixpkgs.nixlore.dev>
In-Reply-To: <128243.patch.ef8936100cd7@nixpkgs.nixlore.dev>
References: <128243@nixpkgs.nixlore.dev> <128243.patch.ef8936100cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128243#discussion_r661826165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pufferpanel/default.nix b/pkgs/servers/pufferpanel/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    cp -r ${src}/assets/email $out/share/pufferpanel/templates
> +    cp -r ${frontend} $out/share/pufferpanel/www
> +
> +    # Wrap the binary with the path to the external files.
> +    mv $out/bin/cmd $out/bin/pufferpanel
> +    wrapProgram "$out/bin/pufferpanel" \
> +      --set PUFFER_PANEL_EMAIL_TEMPLATES $out/share/pufferpanel/templates/emails.json \
> +      --set GIN_MODE release --set PUFFER_PANEL_WEB_FILES $out/share/pufferpanel/www \

```suggestion
      --set GIN_MODE release \
      --set PUFFER_PANEL_WEB_FILES $out/share/pufferpanel/www \
```
