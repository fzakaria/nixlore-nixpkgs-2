From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Add submenu for each generation with specialisation
Date: Mon, 21 Aug 2023 03:58:18 +0000
Message-ID: <245739.rc1299573552@nixpkgs.nixlore.dev>
In-Reply-To: <245739.patch.a39526b3ef44@nixpkgs.nixlore.dev>
References: <245739@nixpkgs.nixlore.dev> <245739.patch.a39526b3ef44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245739#discussion_r1299573552
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -516,38 +516,53 @@ sub addEntry {
> [...]
> +        } else {
> +            my $linkname = basename($link);
> +            $entryName = "($linkname - $date - $version)";
> +        }
> +        addEntry("$name - $entryName", $link, "", 1);
> +    }
> +
> +    if (scalar(@links) != 0) {

```suggestion
    if ($current != 1 && scalar(@links) != 0) {
```

(See other comment.)
