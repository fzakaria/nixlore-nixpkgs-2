From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] install-grub.pl: Do stat() last to not hang on hanging network FS
Date: Tue, 23 Jan 2024 13:15:23 +0000
Message-ID: <253488.rc1463267046@nixpkgs.nixlore.dev>
In-Reply-To: <253488.patch.b9ba9df3e8e6@nixpkgs.nixlore.dev>
References: <253488@nixpkgs.nixlore.dev> <253488.patch.b9ba9df3e8e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253488#discussion_r1463267046
X-GitHub-Login: roberth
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
> +            # which may hang forever on network file systems.

```suggestion
            # -d performs a stat, which can hang forever on network file systems,
            # so we only make this call last, when it's likely that this is the mount point we need.
```
