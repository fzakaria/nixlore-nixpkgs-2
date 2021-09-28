From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py3c: unconditionally drop -Werror (fix gcc-11 build)
Date: Tue, 28 Sep 2021 18:19:53 +0000
Message-ID: <139748.c929509842@nixpkgs.nixlore.dev>
In-Reply-To: <139748@nixpkgs.nixlore.dev>
References: <139748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139748#issuecomment-929509842
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case of `error: ISO C++17 does not allow 'register'` error I'd say the real bug is in `python-2.7` (was fixed in `python-3.4` as https://github.com/python/cpython/commit/9ed5f2726607c57c894af24159b6a7ccf660da7f).

As I understand we have a few alternatives:
1. Backport https://github.com/python/cpython/commit/9ed5f2726607c57c894af24159b6a7ccf660da7f in some form to avoid the warning as it will be in every single user of those headers once we switch to `gcc-11`.
2. Add a workaround to disable this warning in `py3c` (not sure if it's feasible or desired upstream).
3. Avoid `-Werror` downstream and rely on upstream to vet for failures.

[1.] would probably be the cleanest (and probably worst to maintain in terms of collisions with other possible `python-2.7` patches). [3.] is least invasive. Maybe @FRidh has an opinion as a nixpkgs python maintainer.
