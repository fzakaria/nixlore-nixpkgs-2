From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sun, 25 Apr 2021 16:31:24 +0000
Message-ID: <120571.c826351619@nixpkgs.nixlore.dev>
In-Reply-To: <120571@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#issuecomment-826351619
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can I rewrite this to work, when `${cfg.user}` is null?

Use `lib.getAttrByPath`.

> Another question would be: DynamicUser or fixed user? You probably can't give a DynamicUser write permissions to just about anywhere on the local disk. Is this a usecase where someone should specify explicit user/group? Or should we just allocate the borgbackup user/group?

What's the use case for local backups anyway? I can only think of a udisks rule that starts a backup when an external drive is plugged in.
If we want to continue supporting that use case, we should just use the `borg` user that we also use for repos. I wonder why we didn't allocate a static uid for that user.
