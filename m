From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radarr: 0.2.0.1504 -> 3.0.0.4204
Date: Sun, 29 Nov 2020 21:17:20 +0000
Message-ID: <105356.rc532267578@nixpkgs.nixlore.dev>
In-Reply-To: <105356.patch.58979d9c8ca3@nixpkgs.nixlore.dev>
References: <105356@nixpkgs.nixlore.dev> <105356.patch.58979d9c8ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105356#discussion_r532267578
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/radarr/default.nix b/pkgs/servers/radarr/default.nix
> @@ -1,26 +1,37 @@
> [...]
>    '';
>  
> +  postFixup = ''
> +    patchelf --set-rpath ${icu}/lib $out/share/${pname}-${version}/System.Globalization.Native.so
> +  '';
> +
> +  passthru.tests = {
> +    smoke-test = nixosTests.radarr;

nixosTests is undefined :/
