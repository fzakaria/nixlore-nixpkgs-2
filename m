From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: enable extra features
Date: Sun, 22 Jan 2023 20:48:18 +0000
Message-ID: <212134.rc1083541519@nixpkgs.nixlore.dev>
In-Reply-To: <212134.rc1083499736@nixpkgs.nixlore.dev>
References: <212134@nixpkgs.nixlore.dev> <212134.rc1083499736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212134#discussion_r1083541519
X-GitHub-Login: Mic92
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

Yeah, but we do not have any kernel with support for it (and I don't think there is any kernel with openvz support that still receives security updates), so might as well disable it in libvirt as well.
