From: "alexghr" <alexghr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victor-mono: 1.5.2 -> 1.5.3
Date: Sun, 12 Jun 2022 12:39:45 +0000
Message-ID: <176066.rc895168399@nixpkgs.nixlore.dev>
In-Reply-To: <176066.rc895073017@nixpkgs.nixlore.dev>
References: <176066@nixpkgs.nixlore.dev> <176066.rc895073017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176066#discussion_r895168399
X-GitHub-Login: alexghr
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

That's a good point and I don't really understand how the package worked before. I'm new to Nix/NixOS so this might be me not understanding something fully, but here's the issue I encountered:

The package uses `fetchzip`. The `fetchzip` implementation I have found on nixpkgs `master` seems to download the file, unarchive it in `$out` and then delete the archive.
 
The code for version 1.5.2 of this package used `fetchzip` but then unzipped only the files it needed (namely ttf and otf) in the `postFetch` step.

My first attempt was to bump the version number and update the sha256 field but this didn't work because the build script wanted to unzip the archive that `fetchzip` had already deleted.

Now, I'm not sure I did the right thing by modifying `postFetch` but that was the fix I thought was needed for the latest `fetchzip` implementation.

I can delete the extra files from `$out` and update PR (and rebase it on top of master) but it would be really helpful to understand why the old version worked.
