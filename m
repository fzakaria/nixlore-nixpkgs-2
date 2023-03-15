From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 3.4.4 -> 4.0.1
Date: Wed, 15 Mar 2023 20:38:30 +0000
Message-ID: <160410.rc1137748034@nixpkgs.nixlore.dev>
In-Reply-To: <160410.rc856743592@nixpkgs.nixlore.dev>
References: <160410@nixpkgs.nixlore.dev> <160410.rc856743592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160410#discussion_r1137748034
X-GitHub-Login: aanderse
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

I really appreciate the ping! Thanks.
