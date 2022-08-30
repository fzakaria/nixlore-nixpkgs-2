From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Tue, 30 Aug 2022 16:08:30 +0000
Message-ID: <144455.rc958676646@nixpkgs.nixlore.dev>
In-Reply-To: <144455.patch.3abe0af96b10@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev> <144455.patch.3abe0af96b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#discussion_r958676646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/twingate/default.nix b/pkgs/applications/networking/twingate/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  unpackCmd = "mkdir root ; dpkg-deb -x $curSrc root";
> +
> +  postPatch = ''
> +    while read file; do
> +      substituteInPlace "$file" \
> +        --replace "/usr/bin" "$out/bin" \
> +        --replace "/usr/sbin" "$out/bin"
> +    done < <(find etc usr/lib usr/share -type f)

Are there many files that need to be patched? Usually patching should traget closely what needs patching and not be to broad.
