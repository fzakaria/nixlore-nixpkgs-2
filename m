From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pufferpanel: init at 2.2.0
Date: Sun, 27 Jun 2021 16:20:24 +0000
Message-ID: <128243.rc659344749@nixpkgs.nixlore.dev>
In-Reply-To: <128243.patch.ef8936100cd7@nixpkgs.nixlore.dev>
References: <128243@nixpkgs.nixlore.dev> <128243.patch.ef8936100cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128243#discussion_r659344749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pufferpanel/default.nix b/pkgs/servers/pufferpanel/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  postFixup = ''
> +    mkdir $out/share
> +    cp -r ${src}/assets/email $out/share/templates
> +    cp -r ${frontend} $out/share/www
> +
> +    # Wrap the binary with the path to the external files.
> +    mv $out/bin/cmd $out/bin/pufferpanel
> +    wrapProgram "$out/bin/pufferpanel" --set PUFFER_PANEL_EMAIL_TEMPLATES $out/share/templates/emails.json --set GIN_MODE release --set PUFFER_PANEL_WEB_FILES $out/share/www

```suggestion
    wrapProgram "$out/bin/pufferpanel" \
      --set PUFFER_PANEL_EMAIL_TEMPLATES $out/share/templates/emails.json \
      --set GIN_MODE release --set PUFFER_PANEL_WEB_FILES $out/share/www
```
Those paths will probably colide with something in nixpkgs.
