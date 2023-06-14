From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Wed, 14 Jun 2023 14:50:13 +0000
Message-ID: <237544.c1591381598@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1591381598
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe using `createDatabase` is a good enough trade-off.

> If I understand your comment correctly, then this is not the case. You had an error without requires.

If I understand it correctly the error occurred just once and was corrected by the automatic service restart. We don’t know the actual cause and I guess that the error would also have happened with `requires`. `after` does already wait until the service is fully started. This however only applies if both services are started at once (which should be the case in all automatic restarts).

Still not a fan of adding side effects to two services and I would rather let myself or the service itself choose if it wants to be stopped if the database is turned off.

@happysalada I can update this PR so you don’t have to do the extra work

Thanks you two for your time and effort!
