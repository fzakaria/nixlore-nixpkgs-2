From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 3.4.4 -> 4.0.1
Date: Sat, 23 Apr 2022 01:12:12 +0000
Message-ID: <160410.rc856743592@nixpkgs.nixlore.dev>
In-Reply-To: <160410.patch.9e0121abcc06@nixpkgs.nixlore.dev>
References: <160410@nixpkgs.nixlore.dev> <160410.patch.9e0121abcc06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160410#discussion_r856743592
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

Hi @zowoq :wave:

I would like to use the `podman` user units provided by nixpkgs but whenever I use `podman` through its socket I get the following error:

```
podman.service: Failed to locate executable podman: No such file or directory
```

If I modify the user unit to include the absolute path of `podman` everything works flawlessly. It seems like I might be able to tweak this code a bit to patch the right paths in:

https://github.com/NixOS/nixpkgs/blob/1ffba9f2f683063c2b14c9f4d12c55ad5f4ed887/pkgs/applications/virtualization/podman/wrapper.nix#L76

What do you think?
