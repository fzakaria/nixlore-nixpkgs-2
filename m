From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: enable extra features
Date: Sun, 22 Jan 2023 16:59:22 +0000
Message-ID: <212134.rc1083499736@nixpkgs.nixlore.dev>
In-Reply-To: <212134.patch.feaf1a72bc08@nixpkgs.nixlore.dev>
References: <212134@nixpkgs.nixlore.dev> <212134.patch.feaf1a72bc08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212134#discussion_r1083499736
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

Do we need this? I don't think we have openvz support in nixos. I cannot speak about other linux distributions but I would say its not maintained anymore for many years: https://en.wikipedia.org/wiki/OpenVZ
