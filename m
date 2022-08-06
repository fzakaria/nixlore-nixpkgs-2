From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libguestfs: 1.48.0 -> 1.48.4
Date: Sat, 06 Aug 2022 17:12:14 +0000
Message-ID: <185015.c1207249048@nixpkgs.nixlore.dev>
In-Reply-To: <185015@nixpkgs.nixlore.dev>
References: <185015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185015#issuecomment-1207249048
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can wrap any script or executable and set extra environment variables.

By "wrap" you mean `wrapProgram`, right? This actually breaks the virt-* scripts, as they rely on a correct `$0` (which apparently can't be passed via `exec -a` to scripts, but just to binaries):

https://github.com/libguestfs/libguestfs/blob/fadce8d3e7cffd4eadc982e330285a93a3486368/fish/virt-tar-in#L19-L27
