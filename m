From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Tests broken in master and staging
Date: Tue, 25 Aug 2020 13:25:35 +0000
Message-ID: <96197.c680023412@nixpkgs.nixlore.dev>
In-Reply-To: <96197@nixpkgs.nixlore.dev>
References: <96197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96197#issuecomment-680023412
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, I locally modified the `extra-utils` build to invoke `ldd`.

I suspect that `find-libs` may need to be done in topological order.  And the order is changed probably due to different FS for `/nix/store` &ndash; right now it works for me on btrfs and fails on ext4, but so far I've only tried those two machines.
