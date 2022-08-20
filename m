From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: expose serviceDataDir option
Date: Sat, 20 Aug 2022 12:58:06 +0000
Message-ID: <187339.c1221310452@nixpkgs.nixlore.dev>
In-Reply-To: <187339@nixpkgs.nixlore.dev>
References: <187339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187339#issuecomment-1221310452
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention: this service uses `DynamicUser`.

Systemd takes care of the permissions when left in the original location in
`/var/lib`. When storing the data outside of this location, the responsibility
to ensure that the (dynamic) permissions are correct is then left to the user,
which can be tricky.

I personally prefer to bind-mount to `/var/lib/private/rmfakecloud` so that
systemd takes care of that.
