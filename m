From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-settings` app won't launch
Date: Wed, 09 Aug 2023 15:49:41 +0000
Message-ID: <248119.c1671667727@nixpkgs.nixlore.dev>
In-Reply-To: <248119@nixpkgs.nixlore.dev>
References: <248119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248119#issuecomment-1671667727
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ashvith10 You'll need to run `bt` to see the stack, but that looks like the output I managed to reproduce.
If it going through `wl_closure_invoke` into `wl_abort` it should be fixed by https://github.com/NixOS/nixpkgs/pull/248128

@doronbehar That is definitely not related to this issue. It looks like an internal error of `libnvidia-ml`.
I'd recommend checking your `dmesg` log to see if there were errors in the nvidia kernel module.
