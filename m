From: "alexprivalov" <alexprivalov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Thu, 08 Sep 2022 13:42:15 +0000
Message-ID: <144455.rc965987470@nixpkgs.nixlore.dev>
In-Reply-To: <144455.rc958676646@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev> <144455.rc958676646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#discussion_r965987470
X-GitHub-Login: alexprivalov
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

yes, that's required. most of configs contain pathes that should be changed
