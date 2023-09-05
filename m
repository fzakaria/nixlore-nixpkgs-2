From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] install-grub.pl: Do stat() last to not hang on hanging network FS
Date: Tue, 05 Sep 2023 23:16:10 +0000
Message-ID: <253488.rc1316506746@nixpkgs.nixlore.dev>
In-Reply-To: <253488.rc1316367188@nixpkgs.nixlore.dev>
References: <253488@nixpkgs.nixlore.dev> <253488.rc1316367188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253488#discussion_r1316506746
X-GitHub-Login: nh2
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

> Is this the only bottleneck? Looks like there are a few mktmp / tree walking operations throughout the script

As far as I could tell, yes.

The tree walking operations wouldn't go into arbitrary mount points, but this stat did.
