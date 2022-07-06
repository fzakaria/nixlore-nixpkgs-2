From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_lqx, linux_zen: avoid unnecessary prefetch
Date: Wed, 06 Jul 2022 11:53:43 +0000
Message-ID: <180316.rc914748714@nixpkgs.nixlore.dev>
In-Reply-To: <180316.rc914738417@nixpkgs.nixlore.dev>
References: <180316@nixpkgs.nixlore.dev> <180316.rc914738417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180316#discussion_r914748714
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/update-zen.py b/pkgs/os-specific/linux/kernel/update-zen.py
> @@ -78,6 +78,26 @@ def update_file(relpath, variant, version, suffix, sha256):
> [...]
> +            if version_match:
> +                version = version_match.group(1)
> +                continue
> +
> +            suffix_match = re_suffix.match(line)
> +            if suffix_match:
> +                suffix = suffix_match.group(1)
> +                continue

You mean to bail out early? Yeah, I didn't do it in the first place since the file is small enough, but I've added the following (imo, a good compromise between optimization and readability):

```
if version and suffix:
    break 
```
