From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea doesn't work for user other than `gitea`
Date: Sun, 20 Nov 2022 16:23:09 +0000
Message-ID: <201672.c1321173533@nixpkgs.nixlore.dev>
In-Reply-To: <201672@nixpkgs.nixlore.dev>
References: <201672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201672#issuecomment-1321173533
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What if a user wanted to automatically create a user with a different name? I.e., `git`.
> 
> then ... just do it?

While this if of course possible, it's unintuitive to new users. The descriptions of `serivces.gitea.user` only says "User account under which gitea runs", which does not lead one to realise that this will create a user account only with the default value.

If you don't want to change this behaviour, perhaps instead the `cfg.user == "gitea"` check could be changed to `cfg.createUser` with a new boolean flag that defaults to `cfg.user == "gitea"`.

Alternatively the documentation could be improved, adding the line `A user account with this name will be created if left with the default value of "gitea"`.
