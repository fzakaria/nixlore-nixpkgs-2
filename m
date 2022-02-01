From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vengi-tools: 0.0.14 -> 0.0.17 and related changes
Date: Tue, 01 Feb 2022 16:50:51 +0000
Message-ID: <156334.rc796797519@nixpkgs.nixlore.dev>
In-Reply-To: <156334.rc796761711@nixpkgs.nixlore.dev>
References: <156334@nixpkgs.nixlore.dev> <156334.rc796761711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156334#discussion_r796797519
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

> Ok, sounds like it could be fixed if the test data is already ordered maybe?

Unfortunately no. That was the case on the previous version: notice that the roundtrip test did _two_ conversions to let the order stabilize. Now the order appears to be indefinitely unstable.

I'll open and link to a ticket in a bit
