From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 18 Jan 2021 14:03:19 +0000
Message-ID: <100655.c762270425@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-762270425
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's the problem, though: this *was* the whole log message

I'm fairly sure it didn't say `(program)`, and there would have been *something* logged before and after it, at least in verbose mode.

Are you using the verbose mode? (Variously `STEAM_LINUX_RUNTIME_VERBOSE=1` or `PRESSURE_VESSEL_VERBOSE=1` or passing `--verbose` to `pressure-vessel-wrap`, depending precisely how you are running all this and which version you have - you might find [the bug reporting instructions](https://github.com/ValveSoftware/steam-runtime/blob/master/doc/reporting-steamlinuxruntime-bugs.md) useful.)

> It failed immediately as anything non-shell was called

pressure-vessel-wrap does quite a lot of thinking before it gets far enough to run programs in bwrap; if you run it in verbose mode you should see a significant amount of output.
