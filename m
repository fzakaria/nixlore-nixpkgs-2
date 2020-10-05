From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cagebreak: init at 1.4.2
Date: Mon, 05 Oct 2020 16:54:43 +0000
Message-ID: <99604.rc499740059@nixpkgs.nixlore.dev>
In-Reply-To: <99604.rc499322907@nixpkgs.nixlore.dev>
References: <99604@nixpkgs.nixlore.dev> <99604.rc499322907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99604#discussion_r499740059
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cagebreak/default.nix b/pkgs/applications/window-managers/cagebreak/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  outputs = [ "out" "contrib" ];
> +
> +  mesonFlags = [
> +    "-Dxwayland=${stdenv.lib.boolToString (xwayland != null)}"
> +    "-Dversion_override=${version}"
> +  ];
> +
> +  mesonBuildType = "release";

Both `plain` and `release` work. I used the recommended `release` type from the README.
