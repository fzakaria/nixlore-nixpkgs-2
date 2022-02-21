From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blightmud: 3.5.0 -> 3.6.0
Date: Mon, 21 Feb 2022 19:37:35 +0000
Message-ID: <160120.c1047178259@nixpkgs.nixlore.dev>
In-Reply-To: <160120@nixpkgs.nixlore.dev>
References: <160120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160120#issuecomment-1047178259
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll investigate and suggest this PR not be merged until the problem is resolved.

I think I've gotten to the bottom of the problem and it's actually unrelated to the Blightmud version bump. In fact the pre-existing v3.5.0's `blightmud-tts` derivation breaks the same way when using unstable nixpkgs.

The root cause looks like a breakage caused by updating `speechd` from 0.10.2 to 0.11.1 in https://github.com/NixOS/nixpkgs/pull/154050 That brought in [this commit](https://github.com/brailcom/speechd/pull/622/commits/0309a0e4ce49c90c8557e7d23d4ccf2cc508a72b) which added a negative value to an existing enum. That in turn seems to break the `speech-dispatcher` crate's `bindgen` code, which expects a `u32` where it now gets an `i32`. I've opened an issue with [`speech-dispatcher-rs`](https://gitlab.com/ndarilek/speech-dispatcher-rs/-/issues/3) to see if they're able to fix `speechd` 0.11.1 compatibility or if I should pursue other workarounds.

Reverting `speechd` to 0.10.2 fixes both the Blightmud 3.5.0 tts build and the tentative 3.6.0 bump's but I think it will be better to get a 3.6.1 packaged by Blightmud when there is a `tts`/`speech-dispatcher-rs` release that works with `speechd` 0.11.1.
