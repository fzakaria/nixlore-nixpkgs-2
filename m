From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daemontools: add manpages from Debian
Date: Sun, 21 Aug 2022 19:22:25 +0000
Message-ID: <186354.rc950889158@nixpkgs.nixlore.dev>
In-Reply-To: <186354.rc950865626@nixpkgs.nixlore.dev>
References: <186354@nixpkgs.nixlore.dev> <186354.rc950865626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186354#discussion_r950889158
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/daemontools/default.nix b/pkgs/tools/admin/daemontools/default.nix
> @@ -32,8 +40,15 @@ stdenv.mkDerivation rec {
>      for cmd in $(cat package/commands); do
>        install -Dm755 "command/$cmd" "$out/bin/$cmd"
>      done
> +
> +    tar -xz --strip-components=2 -f ${man-pages}
> +    install -v -Dm644 -t $man/share/man/man8 daemontools-man/*.8

Thanks. I updated the commit with you suggestion.
