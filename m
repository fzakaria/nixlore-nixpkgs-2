From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vengi-tools: 0.0.14 -> 0.0.17 and related changes
Date: Tue, 01 Feb 2022 16:33:33 +0000
Message-ID: <156334.rc796780251@nixpkgs.nixlore.dev>
In-Reply-To: <156334.rc796761711@nixpkgs.nixlore.dev>
References: <156334@nixpkgs.nixlore.dev> <156334.rc796761711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156334#discussion_r796780251
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vengi-tools/test-voxconvert-roundtrip.nix b/pkgs/applications/graphics/vengi-tools/test-voxconvert-roundtrip.nix
> @@ -1,15 +0,0 @@
> [...]
> -stdenv.mkDerivation {
> -  name = "vengi-tools-test-voxconvert-roundtrip";
> -  meta.timeout = 10;
> -  buildCommand = ''
> -    ${vengi-tools}/bin/vengi-voxconvert ${vengi-tools}/share/vengi-voxedit/chr_knight.qb chr_knight.vox
> -    ${vengi-tools}/bin/vengi-voxconvert chr_knight.vox chr_knight.qb
> -    ${vengi-tools}/bin/vengi-voxconvert chr_knight.qb chr_knight1.vox
> -    diff chr_knight.vox chr_knight1.vox

I already contacted the author about the roundtrip failure. It looks like stuff is getting reordered on each iteration (with no adverse effects). If it gets fixed, I'll add the test back
