From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pdfstudioviewer: init at 2021.1.2
Date: Mon, 17 Jan 2022 23:48:28 +0000
Message-ID: <155146.rc786335255@nixpkgs.nixlore.dev>
In-Reply-To: <155146.patch.a5b5ef0d37b9@nixpkgs.nixlore.dev>
References: <155146@nixpkgs.nixlore.dev> <155146.patch.a5b5ef0d37b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155146#discussion_r786335255
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudioviewer/default.nix b/pkgs/applications/misc/pdfstudioviewer/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +    mkdir -p $out/bin
> +    mkdir -p $out/share
> +    mkdir -p $out/share/applications
> +    mkdir -p $out/share/pixmaps
> +    cp -r opt/${pname}${year} $out/share/
> +    ln -s $out/share/${pname}${year}/.install4j/${pname}${year}.png  $out/share/pixmaps/
> +    makeWrapper $out/share/${pname}${year}/${pname}${year} $out/bin/${pname}

I think we can create a symlink here as well, a bit cleaner than the shell script makeWrapper creates.
