From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parallel: please remove or fix
Date: Sat, 23 Jan 2021 18:43:03 +0000
Message-ID: <110584.c766158970@nixpkgs.nixlore.dev>
In-Reply-To: <110584@nixpkgs.nixlore.dev>
References: <110584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110584#issuecomment-766158970
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering why this was closed so fast, without being resolved.

TL;DR:
- I think NixOS should remove/reduce the nag-message by default, by one of:
   - patching (like several other distributions)
   - adding an empty "~/.parallel/will-cite" file by default -- but I think this is not possible with Nix
   - adding a wrapper which adds "--will-cite"

  In my opinion, a small patch would be best.
- Adding an optional, by default disabled flag "disableNagMessage" does not make any sense -- except if it is set to true by default. And then, a simple patch would be better.

-----

About other distributions:
- Debian: had an discussion about removing it completely or moving it to non-free, and then has patched out the citation notice to make GNU parallel GPL-compliant.
    https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=884793
    https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=905674
    https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=597050
    https://tracker.debian.org/news/1008286/accepted-parallel-20161222-11-source-into-unstable/

- Arch Linux: has patched out the citation notice and renamed it from GNU parallel to parallel:
  https://github.com/archlinux/svntogit-community/tree/packages/parallel/trunk
- OpenSUSE: has patched out the citation notice:
  https://build.opensuse.org/package/view_file/openSUSE:Factory/gnu_parallel/parallel-remove-nag-screen.patch?expand=0
- Ubuntu: has an open, confirmed bugreport
  https://bugs.launchpad.net/ubuntu/+source/parallel/+bug/1779764
- Fedora: probably uses upstream version
- Linux Mint: unknown; I have not found a "parallel"-package for Linux Mint.
- others: I have not checked


Details:
- Several other distributions have patched out the citation/payment notice. I think this is the way to go.
  If it is patched out completely, or only reduced (to only kindly ask for citation, similar to e.g. https://lists.gnu.org/archive/html/parallel/2013-11/msg00006.html), may be discussed.
  In either way, the request for paying 10000 EUR both is completely inapropriate and probably violates GPL,
  and should always be removed.
  (except if the author switches to a different licence, which allows such requirements)

- GPLv3 and required vs. optional:
  - Does the GPLv3 allow to politely ask for support/citation/donation? Yes.
  - Does the GPLv3 allow to require citation/payment? No.

  So the question is: Is the citation/payment required or purely optional?

  - From what I've read from the author of GNU parallel, Mr. Tange, he considers it as required (cite, pay or don't use the program) and *not* optional (cite or pay or ignore).
  - The problem is, that it's not allowed with GPLv3.
    So, Mr. Tange tries to sidestep the GPLv3, so he can use rules which are forbidden by the GPLv3.
    He often emphasizes, that "the wording was chosen carefully"; effectively with the goal to sidestep GPLv3, so that the citation/payment is not part of the license (which forbids it), but nevertheless is a requirement or at least understood as a requirement by the users.

    But: It's either optional or required -- having it required for the users but optional for legal reasons for the licence does not work. And the program should then also clearly state if it is optional or required.

    The current wording says that it's required: Please cite or pay 10000 EUR.
    (Previous manpage-versions even contained the sentence: "If you use '--will-cite' in scripts you are expected to pay the 10000 EUR, because you are making it harder to see the citation notice.")
