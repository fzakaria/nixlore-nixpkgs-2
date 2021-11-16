From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: fix blkdeactive
Date: Tue, 16 Nov 2021 13:09:52 +0000
Message-ID: <123743.rc750256393@nixpkgs.nixlore.dev>
In-Reply-To: <123743.patch.a4dbe5c10c38@nixpkgs.nixlore.dev>
References: <123743@nixpkgs.nixlore.dev> <123743.patch.a4dbe5c10c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123743#discussion_r750256393
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20737,6 +20737,7 @@ in
>      # which depends on lvm2 again.  But we only need the libudev part
>      # which does not depend on cryptsetup.
>      udev = systemdMinimal;
> +    util-linux = util-linuxMinimal; # break the cyclic dependency

This should also be a multiline comment, explaining the dependency cycle.
