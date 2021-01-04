From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Mon, 04 Jan 2021 12:47:27 +0000
Message-ID: <108262.c753955921@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753955921
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, that's good. If you run into additional problems, try disabling the whole profile - it changes lots of options that could be detrimental to stability, performance or both.

I don't think any package or service should have to check `environment.memoryAllocator.provider` - the option already warns in its description that

> Selecting an alternative allocator (i.e., anything other than `libc`) may result in instability, data loss, and/or service failure.

It should therefore be considered highly experimental, as should the `hardened.nix` profile. It should probably be noted in the manual and source of the profile that it's risky, though.
