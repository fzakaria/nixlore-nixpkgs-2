From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 250.4 -> 251.3
Date: Thu, 07 Jul 2022 06:01:08 +0000
Message-ID: <179681.rc915488044@nixpkgs.nixlore.dev>
In-Reply-To: <179681.rc911919456@nixpkgs.nixlore.dev>
References: <179681@nixpkgs.nixlore.dev> <179681.rc911919456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179681#discussion_r915488044
X-GitHub-Login: Mic92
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

I am not sure I understand. I want certain files checked for the `"tar"` string as it's not the command but a argument as you already said. I think those fixes should be done in this pull request because rebuilding systemd is expensive.
