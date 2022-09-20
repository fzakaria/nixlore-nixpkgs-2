From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18: init at 1.8.1
Date: Tue, 20 Sep 2022 08:42:45 +0000
Message-ID: <191926.c1252031619@nixpkgs.nixlore.dev>
In-Reply-To: <191926@nixpkgs.nixlore.dev>
References: <191926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191926#issuecomment-1252031619
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon 19 Sep 2022, Nick Cao wrote:
> 
> @NickCao requested your review on: NixOS/nixpkgs#191926 julia_18: init at 1.8.1.

Wow! This is no small feat! Is the test suite passing? I tried to get 1.6.0 to build properly from source over a year ago and got stuck with some horrible test failures on macOS and aarch64 if I recall [1].

[1]: https://git.sr.ht/~ninjin/nixpkgs/commit/c02b2762093b950e8788f8da11c361bb8eb7cdf5

Some quick feedback as I am low on time:

1. Should we not lift in Arch’s patches into our own repo?

2. `sanity.patch` should probably be split into separate patches akin to what we have for 1.0, 1.5, etc.

3. Why are we skipping tests for: LibGit2_jll, MozillaCACerts_jll, NetworkOptions, and nghttp2_jll? My understanding was that the Julia test suite detects network connectivity and disables tests accordingly.

4. I think the correct value for `installCheckTarget` is `testall`, unless this has changed recently upstream.

5. I seem to recall that you need `dontStrip = true` to not break backtraces.

Minor concern, I seem to remember the Arch packaging being shunned by several Julia maintainers as being “flaky” due to them swapping up pieces such as Julia’s patched LLVM without understanding the implications. It may thus be a good idea to reach out in #release on the Julia Slack to see if they are happy to provide feedback on this PR.

Other than that, it looks good. But I will have to go oner it line by line once I have the cycles.
