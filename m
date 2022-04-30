From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: add templates to dolphin "create new" menu
Date: Sat, 30 Apr 2022 16:25:29 +0000
Message-ID: <170809.rc862372979@nixpkgs.nixlore.dev>
In-Reply-To: <170809.rc862368819@nixpkgs.nixlore.dev>
References: <170809@nixpkgs.nixlore.dev> <170809.rc862368819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170809#discussion_r862372979
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/wrapper.nix b/pkgs/applications/office/libreoffice/wrapper.nix
> @@ -1,19 +1,33 @@
> [...]
> -  inherit libreoffice dbus;
> -  meta = libreoffice.meta;
> +  inherit dbus libreoffice bash;
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''

Thanks. This is a wrapper previously used `runCommand`. However, I thought I had to change it to `mkDerivation` to get access to the unpackPhase to extract the necessary file. But thanks for the link, I didnt know that I could manually unpack the file using `unpack`.

Going to switch it back to runCommand
