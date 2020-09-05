From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitmproxy: convert to python3Packages
Date: Sat, 05 Sep 2020 14:14:43 +0000
Message-ID: <93701.c687617096@nixpkgs.nixlore.dev>
In-Reply-To: <93701@nixpkgs.nixlore.dev>
References: <93701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93701#issuecomment-687617096
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to how python can only import one version of a module, introducing many versions of a given dependency is not feasible

@jonringer I've been thinking about the fundamental "why?"s of this lately, because I realized that it's not as if even c allows you to "import" (link to) more than one version of a library at once. And we don't have this "one version" stipulation with `pkgs/development/libraries/`. I think the difference really is that with python we expect to be able to compose an arbitrary collection of python packages together into an env and for it to "just work", a common python pattern that doesn't have a straight equivalent in the world of c libraries.

Anyway as far as I'm concerned, this is something that you've removed from my todo list, @veehaitch.

Though I think you might have got the patch's hash wrong (I get `1z5r8izg5nvay01ywl3xc6in1vjfi9f144j057p3k5rzfliv49gg`). And it's always nice to give `fetchpatch` patches a name, e.g. `name = "urwid-lt-2.1.0.patch";`

And this'll need a rebase so that it survives the big `python-packages.nix` sort of 2020.

Otherwise WFM macos 10.14. :+1:
