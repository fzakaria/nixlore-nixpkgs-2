From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash needs dconf
Date: Mon, 06 Jun 2022 03:22:03 +0000
Message-ID: <168205.c1146993859@nixpkgs.nixlore.dev>
In-Reply-To: <168205@nixpkgs.nixlore.dev>
References: <168205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168205#issuecomment-1146993859
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some work to get GnuCash's settings (which use GSettings) to work right on nix in #152518. During that work, I found the same problem. I recall seeing emphatic guidance written by someone authoritative in the nix space that your fix:

> The problem can be fixed by adding programs.dconf.enable = true; to the configuration.

is inappropriate for a nix package because that is system-level configuration that lives outside of any given package.

Since I'm running nixos, I made that change in my `configuration.nix`, and everything with the aforementioned PR began working as expected.

Like you, I find that unsatisfying... especially in the case of using nix as a package manager on a foreign distro.

If you come across any revisions to the canonical nix way of handling this sort of thing, please `@` me.
