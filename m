From: "shortcord" <shortcord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-tuna: init at 1.9.6
Date: Fri, 16 Jun 2023 20:46:44 +0000
Message-ID: <237813.rc1232766790@nixpkgs.nixlore.dev>
In-Reply-To: <237813.rc1232755990@nixpkgs.nixlore.dev>
References: <237813@nixpkgs.nixlore.dev> <237813.rc1232755990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237813#discussion_r1232766790
X-GitHub-Login: shortcord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-tuna/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-tuna/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "obs-tuna";
> +  version = "1.9.6";
> +
> +  nativeBuildInputs = [ cmake qtbase ];
> +  buildInputs = [ obs-studio zlib curl taglib dbus pkg-config wrapQtAppsHook ];

I was actually not sure of the differences until now, I believe a more correct solution would be the following?
```nix
nativeBuildInputs = [ cmake pkg-config wrapQtAppsHook ];
buildInputs = [ obs-studio qtbase zlib curl taglib dbus ];
```
