From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.jpylyzer fails to build on zfs
Date: Tue, 13 Dec 2022 06:02:26 +0000
Message-ID: <205780.c1347789667@nixpkgs.nixlore.dev>
In-Reply-To: <205780@nixpkgs.nixlore.dev>
References: <205780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205780#issuecomment-1347789667
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discussed the same issue some days ago on the unofficial discord and I want to share the results. The problem is, that the test files contain non utf8 characters. When someone follows the recommendation for zfs on Linux, they will set `normalization=formD`, which indirectly sets the property `utf8only=true`. Thus the FS will reject the non uft8 file names. For verification i migrated my nix store to a dataset with `normalization=none` and set `uft8only=false`. With that setting it's build able on zfs.
