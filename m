From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pdfstudioviewer: init at 2021.1.2
Date: Tue, 18 Jan 2022 19:15:25 +0000
Message-ID: <155146.rc787071997@nixpkgs.nixlore.dev>
In-Reply-To: <155146.rc786335255@nixpkgs.nixlore.dev>
References: <155146@nixpkgs.nixlore.dev> <155146.rc786335255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155146#discussion_r787071997
X-GitHub-Login: legendofmiracles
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

Substituting pname everywhere here only makes things harder to read, year makes more sense since it has to be updated with each version
