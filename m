From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: init at 2.4.3
Date: Mon, 31 Jan 2022 19:49:44 +0000
Message-ID: <148154.rc796011637@nixpkgs.nixlore.dev>
In-Reply-To: <148154.rc791103741@nixpkgs.nixlore.dev>
References: <148154@nixpkgs.nixlore.dev> <148154.rc791103741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148154#discussion_r796011637
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/morgen/default.nix b/pkgs/applications/office/morgen/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  buildInputs = [ alsa-lib gtk3 libxshmfence mesa nss ];
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  unpackPhase = ''
> +    dpkg-deb -x ${src} ./
> +  '';

Happy to help :)

I should add that the directory name you're unpacking to (`./morgen-${version}` here) doesn't really matter, but since it gets logged a few times I like it to include the package name and version.
