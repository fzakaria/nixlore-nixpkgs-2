From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Tue, 20 Sep 2022 09:31:47 +0000
Message-ID: <191718.rc975113578@nixpkgs.nixlore.dev>
In-Reply-To: <191718.patch.667f1e1022de@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev> <191718.patch.667f1e1022de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#discussion_r975113578
X-GitHub-Login: SuperSandro2000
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

I think extraInstallCommands should be append by default so that extraInstallString can be removed and to overwrite it you specific installCommands.
