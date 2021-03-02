From: "KaiHa" <KaiHa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot-builder.py: ignore profile names with invalid chars
Date: Tue, 02 Mar 2021 19:22:36 +0000
Message-ID: <114637.rc585842926@nixpkgs.nixlore.dev>
In-Reply-To: <114637.rc585336766@nixpkgs.nixlore.dev>
References: <114637@nixpkgs.nixlore.dev> <114637.rc585336766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114637#discussion_r585842926
X-GitHub-Login: KaiHa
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

Yes, you are right.  I have forgotten that this is Python and that we ask here for forgiveness and not for permission ;)
