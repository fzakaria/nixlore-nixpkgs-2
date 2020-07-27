From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: sysconfdir is "$out/etc" on Darwin, but "/etc" on all other platforms
Date: Mon, 27 Jul 2020 12:47:13 +0000
Message-ID: <93784.c664374763@nixpkgs.nixlore.dev>
In-Reply-To: <93784@nixpkgs.nixlore.dev>
References: <93784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93784#issuecomment-664374763
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **(1) The current implementation of this package does not follow this guidance.**
> 
> How do y'all recommend bringing the package in line with this guidance without breaking the existing Darwin behavior?

Do we need to not break the existing behaviour? Would it be unreasonable to start using `/etc/gitconfig` and mention that people should add `credential.helper=osxkeychain` to there in the release notes?

Alternately, we could patch the [`credential_init`](https://github.com/git/git/blob/07d8ea56f2ecb64b75b92264770c0a664231ce17/credential.c#L11-L15) function to prepend `osxkeychain` to `helpers` on Darwin, as [if it were in the config](https://github.com/git/git/blob/07d8ea56f2ecb64b75b92264770c0a664231ce17/credential.c#L58).


> **(2) Git does not provide any mechanism other than `sysconfdir` to change default behaviors for an installed package.**
> 
> Git's mechanisms for introducing configuration exist at the "system" (a.k.a. `/etc/gitconfig`), "global" (a.k.a. `~/.gitconfig`), "repo", and "worktree" layers. If a system-installed package isn't controlling the "system" file, then which of these should it use?

Neither. All these configuration files should be under full control of the system administrator. Software should have sane defaults (stored either in the `datadir` or in the program itself) and administrator would just override it. Since git does not store the default config values in datadir, we would need to change the defaults in the program, as suggested in the previous paragraph.

> For any subpackage of git that needs to change the default behavior (see the two credential helper examples referenced in this issue, both in the current package and in a not-so-hypothetical subpackage), this guidance makes it challenging to implement at all (i.e., override `makeFlags`), and impossible to implement in a way that doesn't break `/etc/gitconfig`.

I do not think installing programs should change configuration files, that leads to conflicts. At most, they should be linked to some nexus location, typically the `${foo}.d` directories ([example of such overriding](https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html#Configuration%20Directories%20and%20Precedence)).
