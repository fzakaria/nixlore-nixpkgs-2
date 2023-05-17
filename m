From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: (Initial) Generation of multiple certs can be triggered concurrently, causing high system load
Date: Wed, 17 May 2023 22:24:51 +0000
Message-ID: <232505.c1552164531@nixpkgs.nixlore.dev>
In-Reply-To: <232505@nixpkgs.nixlore.dev>
References: <232505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232505#issuecomment-1552164531
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## potential idea for fixing

In my eyes, it is necessary to limit the number of concurrent service runs. One option is mutexes, an even better implementation would be using semaphore semantics to allow a restricted number of runs in parallel.

As I have not found any solutions integrated in systemd to enforce such limit, I am currently investigating the usage of `flock` for file-based mutexes of script runs via their shared state directory. Once this is ready, I'll propose a PR for further discussion.
I am open for any further ideas, either for locking or even different approaches, so feel free to propose them.
