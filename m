From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pomerium: 0.17.1 -> 0.19.0
Date: Sun, 21 Aug 2022 19:20:48 +0000
Message-ID: <187775.rc950889006@nixpkgs.nixlore.dev>
In-Reply-To: <187775.patch.0b16c98205c0@nixpkgs.nixlore.dev>
References: <187775@nixpkgs.nixlore.dev> <187775.patch.0b16c98205c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187775#discussion_r950889006
X-GitHub-Login: SuperSandro2000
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

Could we symlink this?
