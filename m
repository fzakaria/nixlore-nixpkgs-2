From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprint: init at 5.6.1
Date: Sun, 20 Aug 2023 21:40:17 +0000
Message-ID: <241474.c1685403562@nixpkgs.nixlore.dev>
In-Reply-To: <241474@nixpkgs.nixlore.dev>
References: <241474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241474#issuecomment-1685403562
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For comparison purposes, here's my setup:

OS: NixOS (with flakes)
Display manager: i3
\+ Home Manager for user configs

---

I don't know for what reason it runs for me, and not you two.
An option is to get more people to test whether it works for them or not and maybe deduce something from it.

Or maybe you could use `coredumpctl`
First, run `coredumpctl` to get the PID of the crashed process. (It's probably at the bottom.) Then run `coredumpctl debug <PID>` (requires gdb) and run `bt full` in the debugger to see the backtrace. If it's only `??`s then it will be a bit more difficult. But if there's actual function signatures, you might figure something out from it.
I don't really have much experience using core dumps, but it's worth a shot.
