From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copy-tarballs: use all the urls of each file
Date: Tue, 04 Apr 2023 19:43:58 +0000
Message-ID: <223261.rc1157687642@nixpkgs.nixlore.dev>
In-Reply-To: <223261.patch.8fd7b69da1b3@nixpkgs.nixlore.dev>
References: <223261@nixpkgs.nixlore.dev> <223261.patch.8fd7b69da1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223261#discussion_r1157687642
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

Thanks @raboof ! If we want to be pedantic, I should have moved this line (`makeFixedOutputPath`) out of the inner loop – should I do that, or is it not worth it (after all the runtime is dominated by fetching anyway)?
