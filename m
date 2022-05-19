From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pretendard: init at 1.3.0
Date: Thu, 19 May 2022 05:14:07 +0000
Message-ID: <173281.rc876600428@nixpkgs.nixlore.dev>
In-Reply-To: <173281.rc876451828@nixpkgs.nixlore.dev>
References: <173281@nixpkgs.nixlore.dev> <173281.rc876451828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173281#discussion_r876600428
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

I think this is required to clearly distinguish the font path. (below output uses home-manager)

```sh
~/Library/Fonts/HomeManager/opentype
$ ls -al
total 0
drwxr-xr-x  May 17 00:33 .
drwxr-xr-x  May 17 00:33 ..
drwxr-xr-x  May 17 00:33 NerdFonts
drwxr-xr-x  May 17 00:33 Pretendard
drwxr-xr-x  May 17 00:33 PretendardJp
drwxr-xr-x  May 17 00:33 PretendardStd
drwxr-xr-x  May 17 00:33 noto-cjk
```

Is there any reason to unpack all font files in one path?
