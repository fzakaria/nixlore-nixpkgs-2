From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copy-tarballs: use all the urls of each file
Date: Wed, 05 Apr 2023 20:09:41 +0000
Message-ID: <223261.rc1158962782@nixpkgs.nixlore.dev>
In-Reply-To: <223261.rc1157687642@nixpkgs.nixlore.dev>
References: <223261@nixpkgs.nixlore.dev> <223261.rc1157687642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223261#discussion_r1158962782
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/copy-tarballs.pl b/maintainers/scripts/copy-tarballs.pl
> @@ -180,62 +180,65 @@ sub uploadFile {
> [...]
> -        my $storePath = makeFixedOutputPath(0, $algo, $hash, $name);
> +            if (alreadyMirrored($algo, $hash)) {
> +                $have++;
> +                last;
> +            }
>  
> -        print STDERR "mirroring $url ($storePath, $algo, $hash)...\n";
> +            my $storePath = makeFixedOutputPath(0, $algo, $hash, $name);

Moved right before loop.
