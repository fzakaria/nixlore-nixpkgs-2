From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Tue, 25 Jul 2023 14:21:52 +0000
Message-ID: <244152.rc1273626480@nixpkgs.nixlore.dev>
In-Reply-To: <244152.rc1271353788@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.rc1271353788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1273626480
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/extract-darwin-app/default.nix b/pkgs/build-support/extract-darwin-app/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    installPhase = ''
> +    appDir="$out/Applications/${appName}.app"
> +    binDir="$appDir"/Contents/MacOS
> +
> +    mkdir -p $out/bin
> +    if [[ "${toString isDmg}" = "1" ]] ; then
> +      # .dmg uses sourceRoot, which means PWD is already in the sourceRoot

There are multiple usecases.

1. the source is unpacked to contain a folder with a single subfolder `${appName}.app/`

That means we can copy the subfolder with no processing

2. the source is unpacked to contain a folder with multiple subfolders of which one is the `.app` folder

This makes the default `unpackPhase` unhappy as it expects only a single folder https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1136
It is that error which added the necessity for `sourcesRoot`.

3. the source is a folder

I'm now noticing that this isn't supported by the function in its current form.

But this can be the most difficult or the easiest, depending on how it's handled. The reason being at some point the there's a `cd` into the folder by `mkDerivation` --> a `${appName}.app` folder will reveal `Contents/` when a `ls` is run in the installPhase.

This means, either similar processing to now which still requires branching, or detecting whether it's a valid bundle and then doing processing like is done now.

--------

If you have a suggestion to handle this without branching, that'd be great.
