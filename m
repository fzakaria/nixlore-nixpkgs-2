From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 15 Jan 2024 10:39:20 +0000
Message-ID: <133542.rc1452209551@nixpkgs.nixlore.dev>
In-Reply-To: <133542.patch.764d15f59f3f@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.patch.764d15f59f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r1452209551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,100 +1,96 @@
> [...]
> +            if elem "gnome3" buildFlavors then platforms.linux else
> +            if elem "qt" buildFlavors then (remove "aarch64-darwin" platforms.all) else
> +            platforms.all;
> +        longDescription = ''
> +          Pinentry provides a console and (optional) GTK and Qt GUIs allowing users
> +          to enter a passphrase when `gpg' or `gpg2' is run and needs it.
> +        '';
> +        maintainers = with maintainers; [ fpletz ];

```suggestion
        maintainers = with maintainers; [ fpletz ];
        mainProgram = "pinentry";
```
