From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: Install udev-rules file
Date: Tue, 29 Jun 2021 03:19:19 +0000
Message-ID: <128205.rc660251021@nixpkgs.nixlore.dev>
In-Reply-To: <128205.patch.b7a2309786b7@nixpkgs.nixlore.dev>
References: <128205@nixpkgs.nixlore.dev> <128205.patch.b7a2309786b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128205#discussion_r660251021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
> @@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
>    postInstall = ''

```suggestion
  postPatch = ''
    substituteInPlace ../util/z60_flashrom.rules \
      --replace "plugdev" "flashrom"
  '';

  postInstall = ''
```
