From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: enable extra features
Date: Sun, 22 Jan 2023 17:11:55 +0000
Message-ID: <212134.rc1083508135@nixpkgs.nixlore.dev>
In-Reply-To: <212134.rc1083499736@nixpkgs.nixlore.dev>
References: <212134@nixpkgs.nixlore.dev> <212134.rc1083499736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212134#discussion_r1083508135
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
> @@ -18,15 +22,25 @@ stdenv.mkDerivation rec {
> [...]
>  
>    configureFlags = [ "--enable-unicode" "--sysconfdir=/etc" ]
> +    ++ lib.optionals stdenv.isLinux [
> +      "--enable-affinity"
> +      "--enable-capabilities"
> +      "--enable-delayacct"
> +    ]
> +    ++ lib.optional openvzSupport "--enable-openvz"

For what it's worth, support is enabled in libvirt: https://github.com/NixOS/nixpkgs/blob/1c18d9a5fbb064e8b948b75b420e3c3d78d16935/pkgs/development/libraries/libvirt/default.nix#L313
