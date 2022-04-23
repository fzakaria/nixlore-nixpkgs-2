From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnomeExtensions: improve update script
Date: Sat, 23 Apr 2022 08:43:33 +0000
Message-ID: <168981.rc856868629@nixpkgs.nixlore.dev>
In-Reply-To: <168981.patch.d4268e79530b@nixpkgs.nixlore.dev>
References: <168981@nixpkgs.nixlore.dev> <168981.patch.d4268e79530b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168981#discussion_r856868629
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -48,28 +47,39 @@ def fetch_extension_data(uuid: str, version: str) -> Tuple[str, str]:
> [...]
> +    # TODO remove when Vitals@CoreCoding.com version != 53, this extension has a missing manifest.json
> +    if url == 'https://extensions.gnome.org/extension-data/VitalsCoreCoding.com.v53.shell-extension.zip':
> +        url = 'https://extensions.gnome.org/extension-data/VitalsCoreCoding.com.v53.shell-extension_v1BI2FB.zip'
>  
> -    # The first time is for the maintainter, so they may have a personal backup to fix potential issues
> +    # Yes, we download that file two times:
> +
> +    # The first time is for the maintainer, so they may have a personal backup to fix potential issues

That part is commented out anyways for a while now, since the script is running rather stably. So maybe just remove the entire section around that comment?
