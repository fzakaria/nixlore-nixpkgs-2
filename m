From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-firmware: 42.1 -> 42.2
Date: Fri, 03 Jun 2022 13:59:48 +0000
Message-ID: <176106.rc888972957@nixpkgs.nixlore.dev>
In-Reply-To: <176106.patch.d1f54d60aaca@nixpkgs.nixlore.dev>
References: <176106@nixpkgs.nixlore.dev> <176106.patch.d1f54d60aaca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176106#discussion_r888972957
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnome-firmware/default.nix b/pkgs/applications/misc/gnome-firmware/default.nix
> @@ -53,6 +54,11 @@ stdenv.mkDerivation rec {
>      "-Dconsolekit=false"
>    ];
>  
> +  passthru.updateScript = gitUpdater {
> +    inherit pname version;
> +    ignoredVersions = ".(alpha|beta|rc).*";

The initial `.` should probably be escaped or removed.
