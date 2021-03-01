From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: 0.0.23b -> 0.0.24b
Date: Mon, 01 Mar 2021 16:20:52 +0000
Message-ID: <114031.rc584855700@nixpkgs.nixlore.dev>
In-Reply-To: <114031.rc584338896@nixpkgs.nixlore.dev>
References: <114031@nixpkgs.nixlore.dev> <114031.rc584338896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114031#discussion_r584855700
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -1,65 +1,65 @@
> [...]
> -
> +# You can find more instructions on how to build 0ad here:
> +#    https://trac.wildfiregames.com/wiki/BuildInstructions
> +
> +let
> +  # the game requires a special version 78.6.0 of spidermonkey, otherwise
> +  # we get compilation errors. We override the src attribute of spidermonkey_78
> +  # in order to reuse that declartion, while giving it a different source input.

The [Fedora patch](https://src.fedoraproject.org/rpms/0ad/raw/26dc1657f6e3c0ad9f1180ca38cd79b933ef0c8b/f/0ad-mozjs-incompatible.patch) contains two changes – if you remove the second change, which seems no longer necessary, and perhaps fix the line numbers to `@@ -81,19 +81,6 @@` it does apply. But I tend to agree that your solution of overriding the `spidermonkey_78` version is better, since 78.6 is the version that is tested by the 0 A.D. devs.
