From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jiri: init at unstable-2022-07-26
Date: Sun, 08 Aug 2021 10:56:53 +0000
Message-ID: <132847.rc684755577@nixpkgs.nixlore.dev>
In-Reply-To: <132847.rc684015968@nixpkgs.nixlore.dev>
References: <132847@nixpkgs.nixlore.dev> <132847.rc684015968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132847#discussion_r684755577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/jiri/default.nix b/pkgs/applications/version-management/jiri/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    cp -R * $out/
> +    chmod +x $out/jiri
> +  '';
> +
> +  unpackPhase = ''
> +    mkdir -p $out
> +    unzip -d $out $src
> +  '';

unpackPhase by default unpacks the files into a temporary build directory from where you need to copy them to $out. Maybe you need to add stripRoot = false.
