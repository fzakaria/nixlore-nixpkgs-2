From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: Create state directory with correct owner.
Date: Wed, 09 Sep 2020 22:36:52 +0000
Message-ID: <97592.c689858906@nixpkgs.nixlore.dev>
In-Reply-To: <97592@nixpkgs.nixlore.dev>
References: <97592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97592#issuecomment-689858906
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's odd. The [documented behaviour of  `StateDirectory`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=) is clearly to chown that directory to root. At first I thought that having that file owned by chrony would be enough but I don't think it is because chrony does a create+rename to write it. So unless it has a less safe fallback for when it doesn't have permissions it would fail if that directory every got chowned to root. I am quite curious how it is working on your system. Does your `chronyd.service` file have the `StateDirectory=` set?

> Since it's dropping privileges (-u chrony) this really shouldn't be a problem.

I'm not quite sure I understand. Do you mean that it shouldn't be a problem not running as root because it drops privileges anyways or it shouldn't be a problem to write that file because it is started as root?
