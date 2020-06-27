From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcui: init at 0.1.1
Date: Sat, 27 Jun 2020 21:47:23 +0000
Message-ID: <91627.rc446570543@nixpkgs.nixlore.dev>
In-Reply-To: <91627.rc446345438@nixpkgs.nixlore.dev>
References: <91627@nixpkgs.nixlore.dev> <91627.rc446345438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91627#discussion_r446570543
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ddcui/default.nix b/pkgs/applications/misc/ddcui/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    # Using cmake instead of the also-supported qmake because ddcui's qmake
> +    # file is not currently written to support PREFIX installations.
> +    cmake
> +    pkg-config
> +    wrapQtAppsHook

> You can remove wrapQtAppsHook

Great!

> You can remove [...] qtbase

That's a bit surprising, given that the manual gives it as the main example:

https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt

So is it now recommended to include it, or not?
