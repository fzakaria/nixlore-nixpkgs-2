From: "jumper149" <jumper149@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blucontrol-wrapper: init
Date: Tue, 06 Apr 2021 08:16:29 +0000
Message-ID: <116651.rc607632258@nixpkgs.nixlore.dev>
In-Reply-To: <116651.rc607420883@nixpkgs.nixlore.dev>
References: <116651@nixpkgs.nixlore.dev> <116651.rc607420883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116651#discussion_r607632258
X-GitHub-Login: jumper149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blucontrol/wrapper.nix b/pkgs/applications/misc/blucontrol/wrapper.nix
> @@ -0,0 +1,32 @@
> [...]
> +    buildCommand = ''
> +      makeWrapper ${blucontrolEnv}/bin/blucontrol $out/bin/blucontrol \
> +        --prefix PATH : ${lib.makeBinPath [ blucontrolEnv ]}
> +    '';
> +
> +    # trivial derivation
> +    preferLocalBuild = true;
> +    allowSubstitues = false;

> `allowSubstitutes`:
If this attribute is set to false, then Nix will always build this derivation; it will not try to substitute its outputs. This is useful for very trivial derivations (such as writeText in Nixpkgs) that are cheaper to build than to substitute from a binary cache.

Is there even any case `allowSubstitutes` should be used then?

So should it be removed from here too?
https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/applications/window-managers/xmonad/wrapper.nix

I think `preferLocalBuild` could be removed too.
But that is not necessary because it's not disruptive like `allowSubstitutes`?
