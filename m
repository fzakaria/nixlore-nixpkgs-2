From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: don't exit with code 1 on warnings
Date: Tue, 22 Nov 2022 15:53:36 +0000
Message-ID: <201969.c1323890699@nixpkgs.nixlore.dev>
In-Reply-To: <201969@nixpkgs.nixlore.dev>
References: <201969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201969#issuecomment-1323890699
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The warnings will still be in the logs. This only changes the exit code.

which would cause monitoring systems that fire on non-zero exit code to not fire, and the log to potentially never be seen. the question isn't whether the warnings are all gone forever, it's whether any *useful* warnings no longer trigger monitoring systems. such as the repo having been tampered with.
