From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: add typechecking
Date: Mon, 11 Jan 2021 09:13:22 +0000
Message-ID: <108952.rc554906331@nixpkgs.nixlore.dev>
In-Reply-To: <108952.rc554621860@nixpkgs.nixlore.dev>
References: <108952@nixpkgs.nixlore.dev> <108952.rc554621860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108952#discussion_r554906331
X-GitHub-Login: Mic92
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

I did not know that check_output has also a `text` argument. I mainly changed it because before it was returning bytes before which breaks the type check. However people in a few years will probably be more familiar with run than all the other functions.
