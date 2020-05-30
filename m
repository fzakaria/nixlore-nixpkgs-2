From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.11.26 -> 2020.5.28
Date: Sat, 30 May 2020 23:42:29 +0000
Message-ID: <89164.c636398878@nixpkgs.nixlore.dev>
In-Reply-To: <89164@nixpkgs.nixlore.dev>
References: <89164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89164#issuecomment-636398878
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added patch that fixes `resolver` path in subprocess call.
UPDATE: found even more problems with subprocess calls (eg. `pipenv install psycopg2` calls setup.py with interpreter without setuptools), so right now using interpreter with all runtime dependencies in core.py seems like the right thing todo (although my tests worked with `[virtualenv setuptools pip]`)
