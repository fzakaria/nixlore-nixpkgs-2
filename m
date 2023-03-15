From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 3.4.4 -> 4.0.1
Date: Wed, 15 Mar 2023 01:22:38 +0000
Message-ID: <160410.rc1136434127@nixpkgs.nixlore.dev>
In-Reply-To: <160410.rc856743592@nixpkgs.nixlore.dev>
References: <160410@nixpkgs.nixlore.dev> <160410.rc856743592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160410#discussion_r1136434127
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
> @@ -47,26 +47,31 @@ buildGoModule rec {
> [...]
> -    install -Dm644 contrib/systemd/system/podman.{socket,service} -t $out/lib/systemd/system
> +    ${if stdenv.isDarwin then ''
> +      mv bin/{darwin/podman,podman}
> +    '' else ''
> +      install -Dm644 cni/87-podman-bridge.conflist -t $out/etc/cni/net.d
> +      install -Dm644 contrib/tmpfile/podman.conf -t $out/lib/tmpfiles.d
> +      for s in contrib/systemd/**/*.in; do
> +        substituteInPlace "$s" --replace "@@PODMAN@@" "podman" # don't use unwrapped binary

https://github.com/NixOS/nixpkgs/pull/218355

@aanderse We've stopped using the wrapper so systemd units should work without changes on non-nixos.
