From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Mon, 30 Aug 2021 20:25:56 +0000
Message-ID: <131618.rc698783911@nixpkgs.nixlore.dev>
In-Reply-To: <131618.patch.64556974b667@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev> <131618.patch.64556974b667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#discussion_r698783911
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -315,12 +358,15 @@ stdenv.mkDerivation {
> [...]
> +    ++ lib.optionals (withHomed || withCryptsetup) [ libfido2 ]
> +    ++ lib.optionals withLibBPF [ libbpf ]
>    ;
>  
>    #dontAddPrefix = true;
>  
>    mesonFlags = [
> +    # "-Dversion-tag=${version}" FIXME: add this on the next rebuild

This doesn't seem to be in the cache anyways right now, so might as well comment it back in?
