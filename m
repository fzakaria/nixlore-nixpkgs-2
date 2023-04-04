From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copy-tarballs: use all the urls of each file
Date: Tue, 04 Apr 2023 18:51:26 +0000
Message-ID: <223261.rc1157642726@nixpkgs.nixlore.dev>
In-Reply-To: <223261.patch.8fd7b69da1b3@nixpkgs.nixlore.dev>
References: <223261@nixpkgs.nixlore.dev> <223261.patch.8fd7b69da1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223261#discussion_r1157642726
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/copy-tarballs.pl b/maintainers/scripts/copy-tarballs.pl
> @@ -180,62 +180,65 @@ sub uploadFile {
> [...]
> -            next;
> -        }
> +            next if defined $exclude && $url =~ /$exclude/;
>  
> -        my $storePath = makeFixedOutputPath(0, $algo, $hash, $name);
> +            if (alreadyMirrored($algo, $hash)) {
> +                $have++;
> +                last;

So it skips the other URL's for this file :+1:
