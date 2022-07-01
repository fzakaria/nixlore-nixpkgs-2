From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 250.4 -> 251.3
Date: Fri, 01 Jul 2022 12:30:08 +0000
Message-ID: <179681.rc911919456@nixpkgs.nixlore.dev>
In-Reply-To: <179681.patch.a14d1a2e7e8c@nixpkgs.nixlore.dev>
References: <179681@nixpkgs.nixlore.dev> <179681.patch.a14d1a2e7e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179681#discussion_r911919456
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -591,7 +581,7 @@ stdenv.mkDerivation {
>          ''
>            if [[ $(grep -r '${search}' | grep -v "${replacement}" | grep -Ev 'NEWS|^test/' | wc -l) -gt 0 ]]; then
>              echo "Not all references to '${search}' have been replaced. Found the following matches:"
> -            grep '${search}' -r | grep -v "${replacement}" | grep -Ev 'NEWS|^test/'
> +            grep '${search}' -r | grep -v "${replacement}" | grep -Ev 'NEWS|^test/' | grep -Ev "${}"

I guess you meant to add `ignore` support here. I think we shouldn't ignore these files, because `tar` strings in them refer to `systemd-pull tar` argument, which is already replaced with Nix store path in `src/import/pull-tar.c` and others.

Overall `systemd-pull` seems to be broken currently and I think we should fix this in a separate PR.
