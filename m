From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Mon, 04 Jan 2021 10:10:03 +0000
Message-ID: <108262.c753884614@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753884614
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, good catch, @ajs124!

@Thunderbottom Are you perhaps importing the `hardened.nix` profile? If so, comment it out and see if that solves the issue. Otherwise, manually set `environment.memoryAllocator.provider` to `libc`.
