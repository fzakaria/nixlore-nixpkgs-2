From: "Thunderbottom" <Thunderbottom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Mon, 04 Jan 2021 11:59:59 +0000
Message-ID: <108262.c753935741@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753935741
X-GitHub-Login: Thunderbottom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 amazing! Seems like that was the issue.

@talyz yeah, I did have `hardened.nix` in my system configuration. I just manually set `environment.memoryAllocator.provider = "libc"` and everything worked fine!

So does this mean the PHP package needs to check if the `memoryAllocator` provider is set to `scudo` and warn about it?
