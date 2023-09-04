From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: enum type for supportedFilesystems
Date: Mon, 04 Sep 2023 18:24:57 +0000
Message-ID: <253003.c1705601799@nixpkgs.nixlore.dev>
In-Reply-To: <253003@nixpkgs.nixlore.dev>
References: <253003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253003#issuecomment-1705601799
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there's a lot more filesystems that are not in this PR, but I'm not sure if we need them.

That's exactly the issue with this in my opinion. If we make this an enum, we have to list all possible filesystems people would want to use, not just the common ones. Of course we could provide an escape hatch using something like `types.either (types.enum [...]) types.str` but then we also wouldn't error out on unknown filesystems like `"ntfs "`.

Another approach might be to use something like `types.either (types.enum [...]) (types.submodule {...})` which would allow something like `boot.supportedFilesystems = [{otherFs = "ceph";}];` to list filesystems not allowed in the enum. This would be somewhat unwieldy and surprising to use though.
