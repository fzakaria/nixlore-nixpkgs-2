From: "scop" <scop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Tue, 29 Dec 2020 09:40:05 +0000
Message-ID: <107768.c752013329@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-752013329
X-GitHub-Login: scop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In short, NixOS builds packages in a sandbox to make packages more reproducible, usually build system sandbox issues aren't relevant to upstream, so they aren't reported, but if you are interested in that, I'm willing to provide more details.

Sure. I'm interested in getting whatever feasibly can be in the test suite fixed, or gracefully detecting failures and skipping related tests. By "feasibly" I mean not placing "too much" internal info about the test's or completion's working into the test conditions, and not making changes that will adversely affect the test suite's stability (which has been terrible, but is getting better) or completions on other systems.

I'll file separate upstream bug reports about these so they're better trackable, we have too much here I think. 

> In short, sandbox blocks network access

That's fine. I actually run one of the "upstream" test matrix combinations with docker's networking disabled to catch affected cases. This setup is invoked with `NETWORK=none` in the environment and will cause tests known to require networking to be xfailed/skipped gracefully. If you know your setup is like that, I recommend setting that envvar.

Aside, I wonder how much work it would be to add NixOS to our test matrix, or if it's doable in the first place. I know literally nothing about NixOS apart from that it's a Linux system.

> and makes sure only derivations that the derivation requires are visible.

The word "derivation" in this context is not familiar to me. Is it related to dependencies?

>     * `TestChsh` - attempts to access `/etc/shells` which doesn't exist in sandbox.

That I think we should fix upstream, likely by mocking `/etc/shells`.

>     * `TestEtherWake` - attempts to access MAC addresses, sandbox environment only has localhost available which doesn't have a MAC address.

Covered by `NETWORK=none` in env, see your test output.

>     * `TestIfDown`, `TestIfup` - it's using `_configured_interfaces` (https://github.com/scop/bash-completion/blob/fa21b5cecc0ef5885f9eb41abbefcee2b59b258c/bash_completion#L1013) and gets nothing because NixOS is not supported by this function. NixOS doesn't provide `ifup` or `ifdown` commands.

For these we currently check if we're running in a container and xfail if so, but I suppose we should additionally make them do so with `NETWORK=none`.

But in addition to getting green from the test suite, I would be interested in adding support for whatever NixOS provides that we could use for `_configured_interfaces`.

>     * `TestLs` - No user in build sandbox has a valid home.
>     * `TestScreen` - There are no termcap/terminfo files in build sandbox.
>     * `TestService` - systemd is not accessible in build sandbox.

These sound like something we could try and address upstream.

>     * `TestUnitExpand`, `TestUnitExpandTildeByRef` - Some sort of weird confusion about home location, I don't know, may look into it later. Either way, it's probably an issue on our side.

If your setup changes `$HOME` of the user running the tests so that it's not in sync with what `~THATUSER` expands to, that's something I ran into about a week ago when experimenting with [GitHub actions containers](https://docs.github.com/en/free-pro-team@latest/actions/reference/workflow-syntax-for-github-actions#jobsjob_idcontainer, they set `root`s `$HOME` to `/github/home` while the passwd entry still points to `/root` and thus `~root` expands to that too). Those were addressed with https://github.com/scop/bash-completion/commit/3bed0ddbe0aec8e4840ebe8cb3c78bd7568f3b2d and https://github.com/scop/bash-completion/commit/d420329a3df745a817699da8308b2606b646d5c8
