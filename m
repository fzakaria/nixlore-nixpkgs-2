From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Tue, 02 Feb 2021 10:19:35 +0000
Message-ID: <108414.rc568484527@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc568041614@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc568041614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r568484527
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,136 @@
> [...]
> +                def pname_from_url(url: str) -> str:
> +                    url = url.split("/")  # type: ignore
> +                    return url[3] + "-" + url[2]
> +
> +                extension["pname"] = pname_from_url(extension["link"])
> +                extension["link"] = "https://extensions.gnome.org" + extension["link"]
> +
> +                # Replace \u0123 in strings. This is required for nix < 2.3.10

That's a tough question. I had hoped to leave this out because it renders many descriptions as garbage. But this fails to evaluate on systems with Nix < 2.3.10 so I fear we will have to keep this in for the next few years …
