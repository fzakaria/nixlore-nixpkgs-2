From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to NixOS 20.09, some applications do not start when using linuxPackages_hardened, complaining about chrome-sandbox
Date: Wed, 28 Oct 2020 18:03:17 +0000
Message-ID: <97682.c718111448@nixpkgs.nixlore.dev>
In-Reply-To: <97682@nixpkgs.nixlore.dev>
References: <97682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97682#issuecomment-718111448
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexeymuranov wrote—
> Could you give some explanation of what this option does?

It enables unprivileged users to create _user namespaces_, which are a sandboxing feature in the Linux kernel that ironically are known for creating enough security vulnerabilities that Debian patches its kernels to disable this by default.  The NixOS hardened kernel (which is [this](https://github.com/anthraxx/linux-hardened)) seems to agree with Debian on this.

Chromium has two main (mutually exclusive) sandboxing methods, one based on setuid and one based on unprivileged creation of user namespaces ("unprivileged user namespaces"). Apparently the Chromium developers find the setuid sandbox to be more of a maintenance burden and would like to drop it in favor of the user namespace sandbox, but that would mean dropping support for Debian, so I think continuing to use the setuid sandbox seems likely to be supported for a long time by the standards of FOSS (https://github.com/NixOS/nixpkgs/issues/89599#issuecomment-644532117).

@alexeymuranov wrote—
> Is it supposed to be done this way?

I would say the more proper NixOS thing to do is to use [`security.wrappers`](https://search.nixos.org/options?show=security.wrappers&query=security.wrappers&from=0&size=30&sort=relevance&channel=unstable) to enable the necessary setuid sandboxes to work. For Chromium this is done by `security.chromiumSuidSandbox.enable = true`, as previously shown, but for Electron applications such as Atom some investigation may be needed. This may be as simple as putting `${pkgs.atom}/path/about/which/the/error/message/complains` into `security.wrappers`, or it may be not so simple. (I have no familiarity with Electron applications myself.)  If someone figures out what exactly to put in `security.wrappers`, I'm sure a patch to add a new NixOS module for it would be appreciated.
