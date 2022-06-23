From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victor-mono: 1.5.2 -> 1.5.3
Date: Thu, 23 Jun 2022 11:30:45 +0000
Message-ID: <176066.rc904908616@nixpkgs.nixlore.dev>
In-Reply-To: <176066.rc895073017@nixpkgs.nixlore.dev>
References: <176066@nixpkgs.nixlore.dev> <176066.rc895073017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176066#discussion_r904908616
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -17,11 +18,11 @@ fetchzip {
>  
>    postFetch = ''
>      mkdir -p $out/share/fonts/
> -    unzip -j $downloadedFile \*.otf -d $out/share/fonts/opentype
> -    unzip -j $downloadedFile \*.ttf -d $out/share/fonts/truetype
> +    cp --recursive $out/OTF $out/share/fonts/opentype

It might have been that the zip from github contained another zip file, containing the release, and that this changed between version? At least when I try now, both 1.5.2 and 1.5.3 are zipped the same way (only once). Maybe it's a change on github's side? Next option is a change on fetchzip behavior.
