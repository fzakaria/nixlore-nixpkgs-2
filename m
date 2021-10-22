From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualized hosts failing to start guest VM after qemu update 6.0.0 -> 6.1.0
Date: Fri, 22 Oct 2021 06:01:52 +0000
Message-ID: <141596.c949311325@nixpkgs.nixlore.dev>
In-Reply-To: <141596@nixpkgs.nixlore.dev>
References: <141596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141596#issuecomment-949311325
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exposing qemu-common would make things simple to overlay, but it wouldn't be obvious when to use it for new users.

I don't know how to test for processor capabilities, but it would give the best error messages, or even make things "just work". The main reason not to simply drop to a simpler cpu emulation would be speed. I'm not worried about my VM building slower, but someone expecting to interact with a VM might want to know that they are being throttled, and that fixes exist.
