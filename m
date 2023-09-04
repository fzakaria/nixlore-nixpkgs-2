From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PackageKit remounts /nix/store rw
Date: Mon, 04 Sep 2023 23:23:39 +0000
Message-ID: <177946.c1705762331@nixpkgs.nixlore.dev>
In-Reply-To: <177946@nixpkgs.nixlore.dev>
References: <177946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177946#issuecomment-1705762331
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PackageKit uses Nix as a library. From some searching, it looks like local stores are remounted as read-write under the assumption that `unshare(CLONE_NEWNS)` has been called in `main`, but PackageKit doesn't do that.
