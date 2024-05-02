From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL tests fail on Hydra (darwin)
Date: Thu, 02 May 2024 10:46:15 +0000
Message-ID: <198495.c2090175810@nixpkgs.nixlore.dev>
In-Reply-To: <198495@nixpkgs.nixlore.dev>
References: <198495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198495#issuecomment-2090175810
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't just affect `aarch64-darwin` hydra, but also `x86_64-darwin`on hydra. Also this is new. 
I have a successful test with `postgresqltesthook` [here](https://hydra.nixos.org/build/258064401) on 2024-04-22 and a failed one at 2024-04-29.
Main difference is:

Success:
```
selecting dynamic shared memory implementation ... posix
selecting default max_connections ... 100
selecting default shared_buffers ... 128MB
```
Failure:
```
selecting dynamic shared memory implementation ... posix
selecting default max_connections ... 20
selecting default shared_buffers ... 400kB
```

Did something change on the build machines to change these kernel settings?
