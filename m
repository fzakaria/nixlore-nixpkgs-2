From: "flavorjones" <flavorjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: sysconfdir is "$out/etc" on Darwin, but "/etc" on all other platforms
Date: Mon, 27 Jul 2020 12:10:10 +0000
Message-ID: <93784.c664357987@nixpkgs.nixlore.dev>
In-Reply-To: <93784@nixpkgs.nixlore.dev>
References: <93784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93784#issuecomment-664357987
X-GitHub-Login: flavorjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you all for the fast feedback!

@primeos asked:

> > For example, another derivation might fail to build while retrieving dependencies from a private git repository, probably with an "authentication failure" error.

> What do you refer to here? I don't think /etc/gitconfig is/should be bind mounted from the host into the build sandbox (but I didn't check if that's the case or not). Or do you mean something else?

Sorry for not being clear. What I'm referring to is the question of "Why won't my configuration file load?" which can be difficult to answer without digging into the git source code and the nix derivation's setting of `makeFlags`. (The auth failure is a reference to the specific example I gave of using the gitconfig to configure a credential helper.)

---

I understand the guidance being given here that the maintainers would, ideally, like this package to use `/etc/gitconfig`. However, this guidance isn't helpful to me in discerning what next step to take -- it doesn't address these two, related, open issues:

**(1) The current implementation of this package does not follow this guidance.**

How do y'all recommend bringing the package in line with this guidance without breaking the existing Darwin behavior?

**(2) Git does not provide any mechanism other than `sysconfdir` to change default behaviors for an installed package.**

Git's mechanisms for introducing configuration exist at the "system" (a.k.a. `/etc/gitconfig`), "global" (a.k.a. `~/.gitconfig`), "repo", and "worktree" layers. If a system-installed package isn't controlling the "system" file, then which of these should it use?

For any subpackage of git that needs to change the default behavior (see the two credential helper examples referenced in this issue, both in the current package and in a not-so-hypothetical subpackage), this guidance makes it challenging to implement at all (i.e., override `makeFlags`), and impossible to implement in a way that doesn't break `/etc/gitconfig`.
