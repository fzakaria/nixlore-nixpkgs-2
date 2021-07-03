From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC-8.6.5 bootstrap binary installation segfault on musl
Date: Sat, 03 Jul 2021 13:08:29 +0000
Message-ID: <118731.c873405839@nixpkgs.nixlore.dev>
In-Reply-To: <118731@nixpkgs.nixlore.dev>
References: <118731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118731#issuecomment-873405839
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have finished bisecting musl. It suggests that this is the commit that introduces the segfault:

http://git.musl-libc.org/cgit/musl/commit/?id=57f6e85c9de417fef5eece2a5b00c1104321f543

> remove redundant pthread struct members repeated for layout purposes

As written in the bisection notes below, the problematic commit is sandwiched between a commit that introduces a GCC compile failure, and its fix. This made bisecting on the upstream git history impossible. So I reordered the upstream history to squash the GCC compile fix into the compile-breaking commit, in my branch [`ghc-bin-segfault-bisect-musl-reordered-history`](https://github.com/nh2/musl/commits/ghc-bin-segfault-bisect-musl-reordered-history).

With that, I did an automatic `git bisect run` with `(cd ../../nixpkgs && nix-build --no-link -A pkgsMusl.haskell.compiler.ghc865Binary)` _on the `musl` repo with my branch_, where in `../../nixpkgs` I had the `musl` package derivation overridden to have `src = /path/to/musl/checkout;` so that I could build ghc with nix.

I still don't know _why_ that commit would cause the segfault.

## My bisection notes

* Bisecting now on musl with commits between `v1.2.1` and `v1.2.2`:
  * Command: `git bisect run` with `(cd ../../nixpkgs && nix-build --no-link -A pkgsMusl.haskell.compiler.ghc865Binary)`
  * Top terminal: 1.2.1 -- good
  * Result:
    ```
    4d5786544bb52c62fc1ae84d91684ef2268afa05 is the first bad commit
    commit 4d5786544bb52c62fc1ae84d91684ef2268afa05
    Author: Rich Felker <dalias@aerifal.cx>
    Date:   Mon Aug 24 12:29:30 2020 -0400

        add tcgetwinsize and tcsetwinsize functions, move struct winsize

        these have been adopted for future issue of POSIX as the outcome of
        Austin Group issue 1151, and are simply functions performing the roles
        of the historical ioctls. since struct winsize is being standardized
        along with them, its definition is moved to the appropriate header.

        there is some chance this will break source files that expect struct
        winsize to be defined by sys/ioctl.h without including termios.h. if
        this happens, further changes will be needed to have sys/ioctl.h
        expose it too.
    ```
    ```sh
    # git bisect log                                                                                                                       :(
    git bisect start
    # bad: [85e0e3519655220688e757b9d5bfd314923548bd] release 1.2.2
    git bisect bad 85e0e3519655220688e757b9d5bfd314923548bd
    # good: [73cc775bee53300c7cf759f37580220b18ac13d3] release 1.2.1
    git bisect good 73cc775bee53300c7cf759f37580220b18ac13d3
    # bad: [bd153422f28634bb6e53f13f80beb8289d405267] implement _Fork and refactor fork using it
    git bisect bad bd153422f28634bb6e53f13f80beb8289d405267
    # bad: [262003ad9d8894c03fa4b033140e1e14e4c24c4d] fix missing newline in herror output
    git bisect bad 262003ad9d8894c03fa4b033140e1e14e4c24c4d
    # good: [9d4b25b4738dbabf628055601d96ba0609c2b4a8] fix MUSL_LOCPATH search
    git bisect good 9d4b25b4738dbabf628055601d96ba0609c2b4a8 # done that
    # bad: [e7f808e3595ad3111edec57270bdc088f64a418b] configure: add further -Werror=... options to detected CFLAGS
    git bisect bad e7f808e3595ad3111edec57270bdc088f64a418b
    # bad: [19f8642494b7d27b2ceed5c14d4a0b27cb749afe] report res_query failures, including nxdomain/nodata, via h_errno
    git bisect bad 19f8642494b7d27b2ceed5c14d4a0b27cb749afe
    # bad: [9d0b8b92a508c328e7eac774847f001f80dfb5ff] make h_errno thread-local
    git bisect bad 9d0b8b92a508c328e7eac774847f001f80dfb5ff
    # bad: [4d5786544bb52c62fc1ae84d91684ef2268afa05] add tcgetwinsize and tcsetwinsize functions, move struct winsize
    git bisect bad 4d5786544bb52c62fc1ae84d91684ef2268afa05
    # first bad commit: [4d5786544bb52c62fc1ae84d91684ef2268afa05] add tcgetwinsize and tcsetwinsize functions, move struct winsize
    ```
    But there are `gcc` compile failures in between, so this is not a correct bisection.
    The only thing that the above bisection shows is that the commit `add tcgetwinsize` breaks GCC.
    I suspect it is fixed by this followup commit:
    ```
    commit 1ccc804e1345c6e59294f561ac43c3e55ccea1e4
    Author: Rich Felker <dalias@aerifal.cx>
    Date:   Sun Aug 30 16:47:40 2020 -0400

        fix regression with applications that expect struct winsize in ioctl.h
        
        putting the (simple) definition in alltypes.h seems like the best
        solution here. making sys/ioctl.h implicitly include termios.h is
        probably excess namespace pollution.
    ```
    ```sh
    # git bisect log                                                                                                                       :(
    git bisect start
    # bad: [85e0e3519655220688e757b9d5bfd314923548bd] release 1.2.2
    git bisect bad 85e0e3519655220688e757b9d5bfd314923548bd
    # good: [73cc775bee53300c7cf759f37580220b18ac13d3] release 1.2.1
    git bisect good 73cc775bee53300c7cf759f37580220b18ac13d3
    # bad: [bd153422f28634bb6e53f13f80beb8289d405267] implement _Fork and refactor fork using it
    git bisect bad bd153422f28634bb6e53f13f80beb8289d405267
    # bad: [262003ad9d8894c03fa4b033140e1e14e4c24c4d] fix missing newline in herror output
    git bisect bad 262003ad9d8894c03fa4b033140e1e14e4c24c4d
    # good: [9d4b25b4738dbabf628055601d96ba0609c2b4a8] fix MUSL_LOCPATH search
    git bisect good 9d4b25b4738dbabf628055601d96ba0609c2b4a8
    # skip: [e7f808e3595ad3111edec57270bdc088f64a418b] configure: add further -Werror=... options to detected CFLAGS
    git bisect skip e7f808e3595ad3111edec57270bdc088f64a418b
    # ^ due to:
    # ../../gcc-10.2.0/gcc/diagnostic.c: In function ‘int get_terminal_width()’:
    # ../../gcc-10.2.0/gcc/diagnostic.c:123:18: error: aggregate ‘get_terminal_width()::winsize w’ has incomplete type and cannot be defined
    #    struct winsize w;
    #                   ^
    # skip: [19f8642494b7d27b2ceed5c14d4a0b27cb749afe] report res_query failures, including nxdomain/nodata, via h_errno
    git bisect skip 19f8642494b7d27b2ceed5c14d4a0b27cb749afe
    # ^ due to: same gcc build failure
    # skip: [0a312d34b98940f6543b4ae07077d1d59d0afe5b] configure: use additive warnings instead of subtracting from -Wall
    git bisect skip 0a312d34b98940f6543b4ae07077d1d59d0afe5b
    # ^ due to: same gcc build failure
    # bad: [cab0a8fb8d9a1095de3e4c2227bfc37fae93f781] clean up overinclusion in files using TIOCGWINSZ
    git bisect bad cab0a8fb8d9a1095de3e4c2227bfc37fae93f781
    # skip: [3a5b9ae7cf656648c80fe155a5239d9b4fb4c485] deduplicate __pthread_self thread pointer adjustment out of each arch
    git bisect skip 3a5b9ae7cf656648c80fe155a5239d9b4fb4c485
    # ^ due to: same gcc build failure
    git bisect reset
    ```
    At this point I'm aboring this bisect because I've checked manually that every commit in the remaining range will have the GCC compile problem.
    Instead, change musl's history to fix GCC, and bisect on that.
    Narrower range for addressing musl->gcc miscompilation by reording the musl history, squashing fix for `struct winsize` into the change commit:
    ```
    bad:  262003ad9d8894c03fa4b033140e1e14e4c24c4d
    good: 9d4b25b4738dbabf628055601d96ba0609c2b4a8
    ```
    In dir `~/src/musl-bisect-1`:
    ```sh
    git checkout -b ghc-bin-segfault-bisect-musl-reordered-history 262003ad9d8894c03fa4b033140e1e14e4c24c4d
    git rebase -i 9d4b25b4738dbabf628055601d96ba0609c2b4a8
    # pick 4d578654 add tcgetwinsize and tcsetwinsize functions, move struct winsize
    # squash 1ccc804e fix regression with applications that expect struct winsize in ioctl.h
    git checkout aa129861 # `add tcgetwinsize ...` with squashed `fix regression ... struct winsize ...`
    ```
    I pushed that branch here for others to reproduce: https://github.com/nh2/musl/commits/ghc-bin-segfault-bisect-musl-reordered-history
    * [x] Check that the above checkout commit aa129861 does not segfault.
      * Yes, does not segfault.
    * [x] Check that `ghc-bin-segfault-bisect-musl-reordered-history` (commit d1cb169b) segfaults.
      * Yes, does segfault.
    Bisect that range:
    ```
    01c7920f05b62eb41d1acc325e5ba326c435da4c is the first bad commit
    commit 01c7920f05b62eb41d1acc325e5ba326c435da4c
    Author: Rich Felker <dalias@aerifal.cx>
    Date:   Mon Aug 24 22:45:51 2020 -0400

        remove redundant pthread struct members repeated for layout purposes

        dtv_copy, canary2, and canary_at_end existed solely to match multiple
        ABI and asm-accessed layouts simultaneously. now that pthread_arch.h
        can be included before struct __pthread is defined, the struct layout
        can depend on macros defined by pthread_arch.h.
    ```
    ```sh
    # git bisect log
    git bisect start
    # good: [aa129861dc72514cf19041408e5c3d415036b7f5] add tcgetwinsize and tcsetwinsize functions, move struct winsize
    git bisect good aa129861dc72514cf19041408e5c3d415036b7f5
    # bad: [d1cb169bba96de30d0748ec3380cdff42269fe04] fix missing newline in herror output
    git bisect bad d1cb169bba96de30d0748ec3380cdff42269fe04
    # bad: [93574eb5dd2a1f1f24f4ca04be481446ad3505dd] configure: add further -Werror=... options to detected CFLAGS
    git bisect bad 93574eb5dd2a1f1f24f4ca04be481446ad3505dd
    # good: [ea72959b0cb8cab5e7cf6b850fcfc79d86ca29db] deduplicate TP_ADJ logic out of each arch, replace with TP_OFFSET
    git bisect good ea72959b0cb8cab5e7cf6b850fcfc79d86ca29db
    # bad: [01c7920f05b62eb41d1acc325e5ba326c435da4c] remove redundant pthread struct members repeated for layout purposes
    git bisect bad 01c7920f05b62eb41d1acc325e5ba326c435da4c
    # good: [ef1591337091e0d4391ad7144a5c9fbb0f0cfde2] deduplicate __pthread_self thread pointer adjustment out of each arch
    git bisect good ef1591337091e0d4391ad7144a5c9fbb0f0cfde2
    # first bad commit: [01c7920f05b62eb41d1acc325e5ba326c435da4c] remove redundant pthread struct members repeated for layout purposes
    ```
