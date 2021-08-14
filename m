From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Sat, 14 Aug 2021 14:27:49 +0000
Message-ID: <133542.rc688936746@nixpkgs.nixlore.dev>
In-Reply-To: <133542.rc688077869@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.rc688077869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r688936746
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,103 +1,90 @@
> [...]
> -    platforms = platforms.all;
> -    longDescription = ''
> -      Pinentry provides a console and (optional) GTK and Qt GUIs allowing users
> -      to enter a passphrase when `gpg' or `gpg2' is run and needs it.
> -    '';
> -    maintainers = with maintainers; [ ttuegel fpletz ];
> -  };
> +{

I do understand your concern here. Unfortunately this would break the simple discoverability of available flavors in the NixOS gnupg module because it just uses `lib.attrNames pkgs.pinentryFlavors`. Do you have any suggestions?
