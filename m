From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iconnconfig: init at 0.5.2-beta
Date: Mon, 05 Oct 2020 08:42:25 +0000
Message-ID: <99598.rc499434155@nixpkgs.nixlore.dev>
In-Reply-To: <99598.patch.553cf9640681@nixpkgs.nixlore.dev>
References: <99598@nixpkgs.nixlore.dev> <99598.patch.553cf9640681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99598#discussion_r499434155
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/iconnconfig/default.nix b/pkgs/applications/audio/iconnconfig/default.nix
> @@ -0,0 +1,47 @@
> +{ lib
> +, fetchgit
> +, qt512
> +, alsaLib
> +, libusb1
> +}:
> +
> +with qt512;

please use the `libsForQt512.callPackage` function. And is there any specific reason why it needs to be that version? Also note, by using that callPackage function the attributes like `qtbase` are going to be in the lexical scope. So you will have to replace `qt512` with all the attributes in the scope of qt512 in the arguments above.
