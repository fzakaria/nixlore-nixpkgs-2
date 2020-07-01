From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord: Init at 0.0.4
Date: Wed, 01 Jul 2020 14:44:15 +0000
Message-ID: <91738.rc448414019@nixpkgs.nixlore.dev>
In-Reply-To: <91738.rc447728139@nixpkgs.nixlore.dev>
References: <91738@nixpkgs.nixlore.dev> <91738.rc447728139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91738#discussion_r448414019
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gtkcord/default.nix b/pkgs/applications/networking/instant-messengers/gtkcord/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +	  exec = "gtkcord3";
> +	  icon = "gtkcord3";
> +	  categories = "GTK;GNOME;Chat;";
> +  };
> +
> +	preFixup = ''
> +    # Create directory
> +    install -d $out/share/applications/

Right, sorry. For some reason the manpages I found on my phone are outdated so had to work from memory. On my computer, I have: 

> `-D` – create all leading components of `DEST` except the last, or all components of `--target-directory`, then copy `SOURCE` to `DEST`

so the proper invocation would be

```
    install -Dt $out/share/applications "${desktopFile}"/share/applications/*
```

Also you seem to have tab characters mixed in the indentation.
