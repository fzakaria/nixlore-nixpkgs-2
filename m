From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: add typechecking
Date: Sun, 10 Jan 2021 21:02:47 +0000
Message-ID: <108952.rc554622370@nixpkgs.nixlore.dev>
In-Reply-To: <108952.rc554621860@nixpkgs.nixlore.dev>
References: <108952@nixpkgs.nixlore.dev> <108952.rc554621860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108952#discussion_r554622370
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -182,7 +195,9 @@ def main():
>          # be there on newly installed systems, so let's generate one so that
>          # bootctl can find it and we can also pass it to write_entry() later.
>          cmd = ["@systemd@/bin/systemd-machine-id-setup", "--print"]
> -        machine_id = subprocess.check_output(cmd).rstrip()
> +        machine_id = subprocess.run(
> +          cmd, text=True, check=True, stdout=subprocess.PIPE
> +        ).stdout.rstrip()

Not really deprecated (they're not going to be removed), but `run` is the recommended way in almost all cases: https://docs.python.org/3.8/library/subprocess.html#using-the-subprocess-module

BTW, the documentation of the older APIs are here: https://docs.python.org/3.8/library/subprocess.html#older-high-level-api

I particularly find `run` much more readable. Instead of trying to remember what function to use in each case, now you simply need to enable/disable the flags until you have the desired behavior.
