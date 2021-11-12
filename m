From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Fri, 12 Nov 2021 21:27:29 +0000
Message-ID: <144779.rc748595401@nixpkgs.nixlore.dev>
In-Reply-To: <144779.patch.bfcef3aa90a2@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev> <144779.patch.bfcef3aa90a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#discussion_r748595401
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -418,7 +418,7 @@ stdenv.mkDerivation {
>      "-Dnetworkd=${lib.boolToString withNetworkd}"
>      "-Doomd=${lib.boolToString withOomd}"
>      "-Dpolkit=${lib.boolToString withPolkit}"
> -    "-Dcryptsetup=${lib.boolToString withCryptsetup}"
> +    "-Dlibcryptsetup=${lib.boolToString withCryptsetup}"

Example case where we had an incorrect/outdated name of a meson option. What's difficult to know in this case is whether the two options are actually identical in function. It's also pretty common for software to have a lot of similar options (look at the EFI related settings below... some could easily be confused with each other).
