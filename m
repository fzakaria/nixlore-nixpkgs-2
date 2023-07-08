From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: 0.20.0 -> 0.21.0
Date: Sat, 08 Jul 2023 12:43:39 +0000
Message-ID: <241481.c1627233672@nixpkgs.nixlore.dev>
In-Reply-To: <241481@nixpkgs.nixlore.dev>
References: <241481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241481#issuecomment-1627233672
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would guess that `mkRenamedOptionModule` doesn't work because the paths involved aren't actually options. Are you referring to this?

``error: evaluation aborted with the following error message: 'cannot find attribute `services.kubo.settings.Experimental.AcceleratedDHTClient''``

If it's not a true option, it's not guaranteed to exist, and `mkRenamedOptionModule` wouldn't be designed to deal with such a situation. Maybe we should have a `mkRenamedSettingModule` that works for attributes that may not exist? It won't be able to remove the attribute at the old location though (something `mkRenamedOptionModule` can't do either). So then it may have to be `mkRemovedSettingModule`? That way we force the user to remove or rename it. It'd be little more than an assertion though.

cc @infinisil
