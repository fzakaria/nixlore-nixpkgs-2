From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher-ce: init at 1.4.5
Date: Mon, 01 May 2023 15:31:04 +0000
Message-ID: <229146.rc1181658198@nixpkgs.nixlore.dev>
In-Reply-To: <229146.patch.f5332168e9a7@nixpkgs.nixlore.dev>
References: <229146@nixpkgs.nixlore.dev> <229146.patch.f5332168e9a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229146#discussion_r1181658198
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/marble-marcher-ce/default.nix b/pkgs/games/marble-marcher-ce/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      exec = pname;
> +      icon = pname;
> +      desktopName = pname;

It's usually best to avoid this kind of dependency on `pname`. We don't necessarily want binary names, desktop names etc to change if we decide to change `pname`.
