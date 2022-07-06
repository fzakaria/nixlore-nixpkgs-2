From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: init at 1.17.0
Date: Wed, 06 Jul 2022 22:00:23 +0000
Message-ID: <170464.rc915289015@nixpkgs.nixlore.dev>
In-Reply-To: <170464.rc914892973@nixpkgs.nixlore.dev>
References: <170464@nixpkgs.nixlore.dev> <170464.rc914892973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170464#discussion_r915289015
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    # copy icon
> +    install -Dm644 resources/images/logo.png $out/share/icons/hicolor/256x256/apps/open-stage-control.png
> +    install -Dm644 resources/images/logo.svg $out/share/icons/hicolor/scalable/apps/open-stage-control.svg
> +
> +    # wrap electron and include python-rtmidi
> +    makeWrapper '${electron}/bin/electron' $out/bin/open-stage-control \
> +      --argv0 $out/bin/open-stage-control \

It looks like if you exclude `--argv0`, it will just not specify `-a` on the `exec` command (see [here](https://github.com/NixOS/nixpkgs/blob/03f42a04ffc513c56e54d714c44414f091a0ab22/pkgs/build-support/setup-hooks/make-wrapper.sh#L185)), so argv0 would be `${electron}/bin/electron` rather than `$out/bin/open-stage-control`. I'm using `makeWrapper` here instead of `wrapProgram` because it is wrapping across derivations, but let me know if there is a better way I should be doing this

I just pushed an update that uses `makeBinaryWrapper` and `--inherit-argv0` which is a bit nicer too

Thank you again for the review!
