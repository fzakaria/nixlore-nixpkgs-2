From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsd: atomically create state directories with appropriate mode
Date: Mon, 03 May 2021 08:32:55 +0000
Message-ID: <121427.c831111203@nixpkgs.nixlore.dev>
In-Reply-To: <121427@nixpkgs.nixlore.dev>
References: <121427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121427#issuecomment-831111203
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your changes. They do however not improve much. My feedback:

* The secret key directory is created with mod 0700 as root so attackers cannot access the files between them being written and the following chmod/chown.
* With your patch every key is first copied to `/tmp` where they are staying till the next reboot or whenever `/tmp` gets cleared on that system.
* Is install really atomically? The man page does not give any guarantees in that manner. It is a single command but it does still do all syscalls sequentially. It might be using umask, but we could do this as well with the bonus of knowing what is happening under the hood for sure (+ portability with different install commands and versions).
* On the plus side, creating the empty state directories is just one line instead of two/three per directory.

So I am for using `install` where it saves lines of code but I am against using it for storing the keys, since it creates tmp files.
