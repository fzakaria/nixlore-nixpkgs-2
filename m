From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: init at 16.1
Date: Sat, 09 Dec 2023 15:44:40 +0000
Message-ID: <234470.c1848443948@nixpkgs.nixlore.dev>
In-Reply-To: <234470@nixpkgs.nixlore.dev>
References: <234470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234470#issuecomment-1848443948
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the main issue with current postgresql.lib is that it couples the default postgres server version with the default library version. The main advantage of separate libpq is that we can keep libpq updated without touching the binary.

Or perhaps we should just create a postgresql_latest alias and always use `postgresql_latest.lib` instead of using `postgresql.lib`. EDIT: But doing so can be problematic because many of libraries in there (apart of libpq) might not be both backward compatible.
