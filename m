From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Mon, 03 Jan 2022 14:16:31 +0000
Message-ID: <153228.rc777501575@nixpkgs.nixlore.dev>
In-Reply-To: <153228.rc777471553@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.rc777471553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r777501575
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/double-commander/default.nix b/pkgs/applications/misc/double-commander/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    fpc
> +    lazarus
> +    which
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    gtk2

doublecmd doesn't support gtk3 : https://github.com/doublecmd/doublecmd/blob/1c4d8d0b2014c3f9a339dc134eda8f556f9182de/build.sh#L15

And Lazarus by default targets gtk2 : https://github.com/NixOS/nixpkgs/blob/a0dbe47318bbab7559ffbfa7c4872a517833409f/pkgs/development/compilers/fpc/lazarus.nix#L41

Doublecmd does apparently build on qt and it seems that the Lazarus package supports it with an optional flag so maybe worth a try.

I know gtk2 is "old" and all but the thing is lots of applications still depend on it, notably GIMP...
IMHO this kind of issues should be taken upstream, there's not much to do about it in nixpkgs...
