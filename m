From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-install: ask which admin account to set password for
Date: Fri, 28 May 2021 18:09:55 +0000
Message-ID: <124602.c850585253@nixpkgs.nixlore.dev>
In-Reply-To: <124602@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602#issuecomment-850585253
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `--no-root-password` should become `--no-set-password`, but we'll want to accept the old syntax as well, not to break the install automation scripts out there.
>
> Isn't the purpose of `--no-root-password` to prevent logging into the root account by means other than sudo? The semantics should remain the same.

I've reverted this change. `nixos-install < /dev/null` can still be used for unattended installations.

> Alternative would be prompting for each user:

It's now prompting for each user if password is needed.

> In any case we don't need to ask passwords for all declarative users. We only need to ensure that at least one wheel user has a password.

Should I then filter users by membership in `wheel` group?
