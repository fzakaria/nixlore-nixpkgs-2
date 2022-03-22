From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Tue, 22 Mar 2022 04:04:24 +0000
Message-ID: <165188.c1074701697@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1074701697
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some initial tests with `hardware.nvidia.powerManagement.finegrained=true` and `hardware.nvidia.powerManagement.enabled=true` on my AMD+NVIDIA laptop.

It is definitely more power efficient.  But it also is much more buggy.  I encountered a hard Xorg reset when I unplugged my external display connected to my NVIDIA GPU.  The AMD GPU didn't wake up after putting the laptop to sleep so I was left with a black screen and some stack traces in dmesg. https://paste.debian.net/plainh/2cbc538a

Right now, I don't think there's anything that can be done in NixOS to make this better. I think it just needs to be fixed upstream.

So I definitely don't recommend using finegrained on AMD+NVIDIA setups unless you are feeling like testing.

I will see if there's a way to get it working well because I do like the power efficiency and the regular sync mode struggles to drive my internal display at the full 165hz while reverse sync has no trouble at all.

Edit: tried this some more, I get segfaults ([like this](https://bugs.gentoo.org/832047))  when disconnecting my external monitor, which cause a reset of the display manager.  So unless you are prepared to lose your work, I do not recommend trying out this PR for now.
