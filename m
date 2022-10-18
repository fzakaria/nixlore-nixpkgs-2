From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupe-krill: init at 1.4.8
Date: Tue, 18 Oct 2022 19:36:34 +0000
Message-ID: <196298.rc998634056@nixpkgs.nixlore.dev>
In-Reply-To: <196298.patch.2b44223dff38@nixpkgs.nixlore.dev>
References: <196298@nixpkgs.nixlore.dev> <196298.patch.2b44223dff38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196298#discussion_r998634056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dupe-krill/default.nix b/pkgs/tools/filesystems/dupe-krill/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +      };
> +
> +    in
> +    runCommand "dupe-krill-with-cargo.lock" { } ''
> +      cp -R ${source} $out
> +      chmod +w $out
> +      cp ${./Cargo.lock} $out/Cargo.lock
> +    '';

This can easily be done via postFetch
