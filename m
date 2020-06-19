From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Fri, 19 Jun 2020 08:32:28 +0000
Message-ID: <91084.rc442709039@nixpkgs.nixlore.dev>
In-Reply-To: <91084.patch.fa8f2bf34f3f@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev> <91084.patch.fa8f2bf34f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#discussion_r442709039
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
> @@ -0,0 +1,250 @@
> [...]
> +        mtime=mtime,
> +        add_nix=add_nix,
> +        filter=filter
> +    )
> +    (checksum, size) = extract_checksum.extract()
> +
> +    path = f"{checksum}/layer.tar"
> +    ti = tarfile.TarInfo(path)

mind using something slightly more telling than `ti` like maybe say `tarInfo` ? (Mostly because the scope in which it is valid is a big bigger here whereas below it's only like a few lines in some cases)
