From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Thu, 11 Mar 2021 05:46:18 +0000
Message-ID: <115841.rc592081742@nixpkgs.nixlore.dev>
In-Reply-To: <115841.rc591941577@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev> <115841.rc591941577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#discussion_r592081742
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19699,7 +19699,7 @@ in
>      # udev is the same package as systemd which depends on cryptsetup
>      # which depends on lvm2 again.  But we only need the libudev part
>      # which does not depend on cryptsetup.
> -    udev = systemdMinimal;
> +    udev = if stdenv.hostPlatform.isMusl then null else systemdMinimal;

Have a look at lvm2, it does different things depending if udev is null. Since when is it not acceptable to override it like this?
