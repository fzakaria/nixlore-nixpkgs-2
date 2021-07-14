From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Wed, 14 Jul 2021 00:14:53 +0000
Message-ID: <124315.rc669191807@nixpkgs.nixlore.dev>
In-Reply-To: <124315.rc669163844@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.rc669163844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r669191807
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
> @@ -26,4 +26,16 @@
> [...]
> +
> +  # These are overrides for the manually packaged ones (some of which got deleted – as in: replaced with
> +  # some automatic packaging –, but we still need the "old" name for backwards compatibility).
> +  "appindicatorsupport@rgcjonas.gmail.com" = "appindicator";
> +  "unredirect@vaina.lt" = "disable-unredirect";
> +  "drawOnYourScreen@abakkk.framagit.org" = "draw-on-your-screen";
> +  "EasyScreenCast@iacopodeenosee.gmail.com" = "easyScreenCast";
> +  "gnome-fuzzy-app-search@gnome-shell-extensions.Czarlie.gitlab.com" = "fuzzy-app-search";

That only affects the attribute path, not the derivation name:

```
nix-repl> gnomeExtensions.disable-unredirect
«derivation /nix/store/xwhialxgr3qpfwvn4r0mbzmzzdlcsyr1-gnome-shell-extension-disable-unredirect-fullscreen-windows-3.drv»
```
