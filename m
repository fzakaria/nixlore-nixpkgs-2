From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pomerium: 0.17.1 -> 0.19.0
Date: Sun, 21 Aug 2022 23:45:20 +0000
Message-ID: <187775.rc950917508@nixpkgs.nixlore.dev>
In-Reply-To: <187775.rc950889006@nixpkgs.nixlore.dev>
References: <187775@nixpkgs.nixlore.dev> <187775.rc950889006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187775#discussion_r950917508
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/pomerium/default.nix b/pkgs/servers/http/pomerium/default.nix
> @@ -68,8 +90,11 @@ buildGoModule rec {
> [...]
>      EOF
> -    sha256sum '${envoy}/bin/envoy' > internal/envoy/files/envoy.sha256
> -    echo '${envoy.version}' > internal/envoy/files/envoy.version
> +    sha256sum '${envoy}/bin/envoy' > pkg/envoy/files/envoy.sha256
> +    echo '${envoy.version}' > pkg/envoy/files/envoy.version
> +
> +    # put the built UI files where they will be picked up as part of binary build
> +    cp ${ui}/libexec/pomerium/deps/pomerium/dist/* ui/dist

Does not seem like it -- when trying with symlink instead of copy go throws this:
```
error: builder for '/nix/store/nvgagk6nf868ynlaqpxjid2hqcn31ccw-pomerium-0.18.0.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/p2bcliccaw5f1vd0iraw4qswgq1nc7b6-source
       > source root is source
       > patching sources
       > applying patch /nix/store/ih5l43l8z9xwavckpv58f4yrg1pgpfsm-external-envoy.diff
       > patching file pkg/envoy/envoy.go
       > configuring
       > building
       > Building subPackage ./cmd/pomerium
       > ui/embed_local.go:14:13: pattern dist/*: cannot embed irregular file dist/index.css
