From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xivauncher
Date: Wed, 03 May 2023 06:11:00 +0000
Message-ID: <229476.c1532494021@nixpkgs.nixlore.dev>
In-Reply-To: <229476@nixpkgs.nixlore.dev>
References: <229476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229476#issuecomment-1532494021
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current guess is that we're hitting a new kernel bug in 6.1: https://lore.kernel.org/all/cb8dc31a-fef2-1d09-f133-e9f7b9f9e77a@sony.com/ (as evidenced by `strace nuget init`, which shows that a mmap call with MAP_32BIT fails, but mono doesn't check its return value before dereferencing it).

(We were discussing this in the [Matrix chat](https://matrix.to/#/#dotnet:nixos.org))
