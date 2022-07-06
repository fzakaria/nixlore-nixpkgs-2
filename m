From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_lqx, linux_zen: avoid unnecessary prefetch
Date: Wed, 06 Jul 2022 11:40:52 +0000
Message-ID: <180316.rc914738417@nixpkgs.nixlore.dev>
In-Reply-To: <180316.patch.168cdcd9bdaf@nixpkgs.nixlore.dev>
References: <180316@nixpkgs.nixlore.dev> <180316.patch.168cdcd9bdaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180316#discussion_r914738417
X-GitHub-Login: psydvl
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

Maybe add something like this:
```python
    anychecked = False
    with fileinput.FileInput(file_path, mode='r') as f:
        for line in f:
            version_match = re_version.match(line)
            if version_match:
                version = version_match.group(1)
                if anychecked:
                    break
                else:
                    anychecked = True
                    continue

            suffix_match = re_suffix.match(line)
            if suffix_match:
                suffix = suffix_match.group(1)
                if anychecked:
                    break
                else:
                    anychecked = True
                    continue
```
