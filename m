From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copy-tarballs: use all the urls of each file
Date: Tue, 04 Apr 2023 19:47:18 +0000
Message-ID: <223261.rc1157690419@nixpkgs.nixlore.dev>
In-Reply-To: <223261.patch.8fd7b69da1b3@nixpkgs.nixlore.dev>
References: <223261@nixpkgs.nixlore.dev> <223261.patch.8fd7b69da1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223261#discussion_r1157690419
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/copy-tarballs.pl b/maintainers/scripts/copy-tarballs.pl
> @@ -180,62 +180,65 @@ sub uploadFile {
> [...]
> +                print STDERR "skipping $url (unsupported scheme)\n";
> +                next;
> +            }
>  
> -        next if defined $exclude && $url =~ /$exclude/;
> +            if ($isPatch) {
> +                print STDERR "skipping $url (support for patches is missing)\n";
> +                next;

Likewise, `$isPatch` should be checked outside of the inner loop. Either that, or I should call `last`.
