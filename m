From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: fix build, binaries and udev rules
Date: Tue, 14 Jun 2022 19:04:51 +0000
Message-ID: <177658.rc897226280@nixpkgs.nixlore.dev>
In-Reply-To: <177658.patch.7b074066b69e@nixpkgs.nixlore.dev>
References: <177658@nixpkgs.nixlore.dev> <177658.patch.7b074066b69e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177658#discussion_r897226280
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tiscamera/default.nix b/pkgs/os-specific/linux/tiscamera/default.nix
> @@ -33,13 +36,19 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      cp ${catch2}/include/catch2/catch.hpp external/catch/catch.hpp
> +
> +    substituteInPlace ./data/udev/80-theimagingsource-cameras.rules.in \
> +      --replace "/bin/sh" "${bash}/bin/sh" \

I think you want to use `runtimeShell` instead.
