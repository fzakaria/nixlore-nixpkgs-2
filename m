From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot-builder.py: ignore profile names with invalid chars
Date: Tue, 02 Mar 2021 08:00:34 +0000
Message-ID: <114637.rc585336766@nixpkgs.nixlore.dev>
In-Reply-To: <114637.patch.e2be5dc1f4f1@nixpkgs.nixlore.dev>
References: <114637@nixpkgs.nixlore.dev> <114637.patch.e2be5dc1f4f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114637#discussion_r585336766
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -219,7 +219,10 @@ def main():
> 
>      gens = get_generations()
>      for profile in get_profiles():
> -        gens += get_generations(profile)
> +        if set(profile) & set(r'><:"/\|?*'):
> +            print("ignoring profile '{}' as it contains characters that are not valid for filenames on vfat filesystems".format(profile), file=sys.stderr)

Wouldn't it be easier to wrap the `write_entry` (or the `open`) in a `try-except OSError` block? I guess there are more unicode chars out there that can be dangerous...
And maybe something like "ignoring profile '{}' _in the list of boot entries_"? Otherwise the message from `nixos-rebuild` might be a bit confusing, because the profile itself actually exists.
