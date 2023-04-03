From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot-builder only ignores OSError "invalid argument"
Date: Mon, 03 Apr 2023 19:56:16 +0000
Message-ID: <206445.rc1156398917@nixpkgs.nixlore.dev>
In-Reply-To: <206445.patch.2638fb722ec7@nixpkgs.nixlore.dev>
References: <206445@nixpkgs.nixlore.dev> <206445.patch.2638fb722ec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206445#discussion_r1156398917
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -302,8 +302,12 @@ def main() -> None:
>              if is_default:
>                  write_loader_conf(*gen)
>          except OSError as e:
> -            profile = f"profile '{gen.profile}'" if gen.profile else "default profile"
> -            print("ignoring {} in the list of boot entries because of the following error:\n{}".format(profile, e), file=sys.stderr)
> +            # See https://github.com/NixOS/nixpkgs/issues/114552
> +            if e.errno == 22:

could you add that `22 = EINVAL` ?
