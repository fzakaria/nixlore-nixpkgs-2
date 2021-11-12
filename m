From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Fri, 12 Nov 2021 21:30:22 +0000
Message-ID: <144779.rc748596701@nixpkgs.nixlore.dev>
In-Reply-To: <144779.patch.bfcef3aa90a2@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev> <144779.patch.bfcef3aa90a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#discussion_r748596701
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -456,7 +456,6 @@ stdenv.mkDerivation {
>      "-Dsysvinit-path="
>      "-Dsysvrcnd-path="
>  
> -    "-Dkill-path=${coreutils}/bin/kill"

Case where we had a non-existent build option. What is hard to know is whether we needed that build option in for compatibility on Nix. i.e. did systemd start hard coding the path to `kill` or did they implement `kill` inside of systemd?
