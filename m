From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yubioath-flutter: init at 6.0.2
Date: Fri, 02 Dec 2022 03:33:00 +0000
Message-ID: <203743.rc1037756308@nixpkgs.nixlore.dev>
In-Reply-To: <203743.rc1035959140@nixpkgs.nixlore.dev>
References: <203743@nixpkgs.nixlore.dev> <203743.rc1035959140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203743#discussion_r1037756308
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yubioath-flutter/default.nix b/pkgs/applications/misc/yubioath-flutter/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  preInstall = ''
> +    # Make sure we have permission to delete things CMake has copied in to our build directory from elsewhere.
> +    chmod -R +w build/
> +  '';
> +  postInstall = ''
> +    # Swap the authenticator-helper symlink with the correct symlink.
> +    rm "$out/app/helper/authenticator-helper"
> +    ln -s "${helper}/bin/authenticator-helper" "$out/app/helper/authenticator-helper"

I wanted to leave it like this so it actually explicitly fails if something has changed such that app/helper/authenticator-helper is missing, but to be honest I think that's not a particularly interesting failure mode anyway, so let's change it.
