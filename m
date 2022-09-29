From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Thu, 29 Sep 2022 15:24:40 +0000
Message-ID: <191718.rc983692351@nixpkgs.nixlore.dev>
In-Reply-To: <191718.rc975113578@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev> <191718.rc975113578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#discussion_r983692351
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -55,12 +63,33 @@ rec {
> [...]
> +        if [ -f "$out/bin/${name}" ]; then
> +          mv "$out/bin/${name}" "$out/bin/${lib.getName name}"
> +        fi
> +
> +        # Appimages always have a desktop file, copy it to our output
> +        mkdir -p $out/share/applications
> +        cp ${extracted}/*.desktop $out/share/applications
> +      '' + lib.optionalString (extraInstallString != "") extraInstallString;

Note quite sure what you mean with "to overwrite it you specific installCommands". `extraInstall` defaults to an emtpy string already, do we need a way to override that?

I've appended it by default now and removed `extraInstallString`.
