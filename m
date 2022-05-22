From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pretendard: init at 1.3.0
Date: Sun, 22 May 2022 04:26:59 +0000
Message-ID: <173281.rc878791451@nixpkgs.nixlore.dev>
In-Reply-To: <173281.rc876451828@nixpkgs.nixlore.dev>
References: <173281@nixpkgs.nixlore.dev> <173281.rc876451828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173281#discussion_r878791451
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/pretendard/default.nix b/pkgs/data/fonts/pretendard/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      name = "${pname}-${version}";
> +
> +      url = "https://github.com/orioncactus/pretendard/releases/download/v${version}/${typeface}-${version}.zip";
> +      inherit sha256;
> +
> +      postFetch = ''
> +        mkdir -p $out/share/fonts/opentype/${typeface}
> +        unzip -j $downloadedFile "*.otf" -d $out/share/fonts/opentype/${typeface}/

Oh I found many other fonts are really using that way. I will change to remove sub directory.
