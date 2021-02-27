From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: open temporary file in binary mode to avoid ecoding issues
Date: Sat, 27 Feb 2021 23:35:14 +0000
Message-ID: <114582.rc584205255@nixpkgs.nixlore.dev>
In-Reply-To: <114582.rc584175815@nixpkgs.nixlore.dev>
References: <114582@nixpkgs.nixlore.dev> <114582.rc584175815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114582#discussion_r584205255
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -105,7 +105,7 @@ def write_entry(profile, generation, machine_id):
>  
>      with open("%s/kernel-params" % (generation_dir)) as params_file:
>          kernel_params = kernel_params + params_file.read()
> -    with open(tmp_path, 'w') as f:
> +    with open(tmp_path, 'wb') as f:

For me this does not seem to work:
```python
tmp_path = '/home/user/test"conf.tmp' # working (also without binary mode)
tmp_path = '/boot/loader/entries/test"conf.tmp' # failing

with open(tmp_path, 'wb') as f:
    print("Working")

import os
os.remove(tmp_path)
```
on the vfat `/boot`-partition still throws
```
Traceback (most recent call last):
  File "test.py", line 3, in <module>
    with open(tmp_path, 'wb') as f:
OSError: [Errno 22] Invalid argument: '/boot/loader/entries/test"conf.tmp'
```
while the same file on my ext4 Home partition is fine.
Note that I am not even atempting to write - the opening/creating is the problem.

I wonder if the easiest "fix" would be to wrap it into a try/catch block, since I couldn't figure out any solution to this problem and I don't know if limiting the allowed generation-name-chars only because of a systemd-boot entry on an antique file system is a valid reason - #9800 asked for valid chars in general but it is still open
