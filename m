From: "untitaker" <untitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vdirsyncer: why is there a default plus a stable?
Date: Sat, 07 Nov 2020 10:31:01 +0000
Message-ID: <103026.c723428551@nixpkgs.nixlore.dev>
In-Reply-To: <103026@nixpkgs.nixlore.dev>
References: <103026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103026#issuecomment-723428551
X-GitHub-Login: untitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds correct, thanks

On Sat, Nov 7, 2020, at 11:27, Damien Cassou wrote:
>

> From what I understand (which is not much, please correct me):

>  1. At first their was one Python version of vdirsyncer that worked fine for years. Then, maintenance decreased and the package was marked as broken in nixpkgs.
>  2. The original author (@untitaker <https://github.com/untitaker>) of vdirsyncer decided to re-implement (part of) vdirsyncer in Rust. Nixpkgs made `vdirsyncer` point to the Rust version and renamed the Python historical version to `vdirsyncerStable`.
>  3. Eventually, @untitaker <https://github.com/untitaker> gave up on the Rust version.
>  4. @WhyNotHugo <https://github.com/WhyNotHugo> decided to take over maintenance of the Python version.
>  5. @marsam <https://github.com/marsam> and I updated the vdirsyncerStable <https://github.com/NixOS/nixpkgs/pull/91918> to point to the work of @WhyNotHugo <https://github.com/WhyNotHugo> and mark the package as working again.
> My conclusion on what needs to be done now:

>  1. Remove `pkgs/development/python-modules/vdirsyncer/default.nix`;
>  2. Rename `stable.nix` to `default.nix`;
>  3. Make `vdirsyncer` and `vdirsyncerStable` point to `default.nix`;
>  4. Deprecate `vdirsyncerStable`.

> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/issues/103026#issuecomment-723428168>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAGMPRJBHP2JNZWAI33BVE3SOUOIZANCNFSM4TM4UZ6Q>.
