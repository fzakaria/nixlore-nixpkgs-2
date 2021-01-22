From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move "unstable" from version to pname
Date: Fri, 22 Jan 2021 09:48:04 +0000
Message-ID: <110442.c765281133@nixpkgs.nixlore.dev>
In-Reply-To: <110442@nixpkgs.nixlore.dev>
References: <110442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110442#issuecomment-765281133
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think this change was needed for repology. not sure if it is still needed @jtojnar

Repology currently uses value `nix-env` parses from `name`. So the only way to make it work is to make `-unstable` suffix of version. See https://github.com/NixOS/nixpkgs/pull/100833



> When a revision is used instead of a reference or explicit release, it not always means it corresponds to an unstable version. The `unstable'` addition to the name is to indicate the unstable variant, as @jonringer points out, to differentiate from the stable version. Sometimes, we need to fetch a revision because using patches is not workable. Changing the `pname` affects `nix-env` users.

`nix-env` only uses `name` so it does not matter for it whether `unstable` is a suffix of `pname` or `prefix` of version. The reason why we started moving `unstable` to version is to be able to get project name programmatically and because it makes more sense when we interpret `pname` as project name.



> so they don't get updates for installed packages, because the name does not exist anymore? that would be indeed very bad.
> 
> with the current rules, that would happen every time a package switches from stable to unstable release and the other way around

Yes, that is correct.

> and i'm not sure if nix would update a package if the version changes from 0.5 to 2021-01-05

If `parseDrvName` returns the same name component then it should. `2012-01-05` is lexicographically greater than 0.5, AFAICT. The other way around probably will not work, unless user explicitly specifies update policy flag https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-711035515

> this one time i didn't question the existing rules, but it looks like i should grimacing
> 
> so, how can we get to a consistent state from here. nixpkgs is a mess

We need policy change along the lines of https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-711032331 and https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-712411822. That works for both `nix-env` and repology (if unstable is part of `pname` there is another, stable package with `pname` matching the project name). Of course, that requires consensus, which requires patience.
