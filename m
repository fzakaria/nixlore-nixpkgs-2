From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] install-grub.pl: Do stat() last to not hang on hanging network FS
Date: Tue, 05 Sep 2023 20:21:02 +0000
Message-ID: <253488.rc1316367188@nixpkgs.nixlore.dev>
In-Reply-To: <253488.patch.b9ba9df3e8e6@nixpkgs.nixlore.dev>
References: <253488@nixpkgs.nixlore.dev> <253488.patch.b9ba9df3e8e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253488#discussion_r1316367188
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -155,6 +154,11 @@ sub GetFs {
>  
>          # Is it better than our current match?
>          if (length($mountPoint) > length($bestFs->mount)) {
> +
> +            # Check if it's a real directory. Do this last, because it does a stat(),

Is this the only bottleneck? Looks like there are a few mktmp / tree walking operations throughout the script

but LGTM as an inconsequential change.
