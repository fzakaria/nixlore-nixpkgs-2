From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS has issues with performace on btrfs filesystem.
Date: Sun, 11 Apr 2021 10:08:45 +0000
Message-ID: <119100.c817282318@nixpkgs.nixlore.dev>
In-Reply-To: <119100@nixpkgs.nixlore.dev>
References: <119100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119100#issuecomment-817282318
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been using btrfs for the nix store for quite some time without any issues. I do garbage collection manually from time to time though.
There used to be a problem with compression being ignored (https://github.com/NixOS/nix/issues/3550), which should be fixed now. `copy-on-write` is certainly not an issue (unless there is a bug), since data from the nix store is never modified at all.

Maybe btrfs has issues with the `heavy read + delete` pattern that occurs when gc happens while booting?
Also while data in the store proper (/nix/store) is never modified, /nix/var/ contains logs and a database, so it might be worth setting `nocow` on that directory.
Also nix with flakes writes to a cache in the home directory I think, so if that is on btrfs as well, it might also potentially affect performance.
