From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: Add GNOME 43
Date: Tue, 27 Sep 2022 11:28:06 +0000
Message-ID: <192929.rc981116921@nixpkgs.nixlore.dev>
In-Reply-To: <192929.rc979450419@nixpkgs.nixlore.dev>
References: <192929@nixpkgs.nixlore.dev> <192929.rc979450419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192929#discussion_r981116921
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
> @@ -59,8 +59,9 @@ in rec {
>    gnome40Extensions = mapUuidNames (produceExtensionsList "40");
>    gnome41Extensions = mapUuidNames (produceExtensionsList "41");
>    gnome42Extensions = mapUuidNames (produceExtensionsList "42");
> +  gnome43Extensions = mapUuidNames (produceExtensionsList "43");
>  
> -  gnomeExtensions = lib.trivial.pipe (gnome40Extensions // gnome41Extensions // gnome42Extensions) [
> +  gnomeExtensions = lib.trivial.pipe (gnome40Extensions // gnome41Extensions // gnome42Extensions // gnome43Extensions) [

I personally don't see an issue with having all in there, since by default they will just not get loaded if you don't set `disable-extension-version-validation = true`. In some cases, old extensions keep working even if they are not built for a newer version. Also updating them will not really take that much more time. But 3 is probably enough?
