From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/borgbackup: Borgbackup retry
Date: Fri, 10 Jun 2022 13:18:21 +0000
Message-ID: <99196.c1152352080@nixpkgs.nixlore.dev>
In-Reply-To: <99196@nixpkgs.nixlore.dev>
References: <99196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99196#issuecomment-1152352080
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dotlambda, I have no experience with NixOS tests. How would I start a server after starting a job on it?

By replacing `start_all()` with `client.start()` and trying to backup once while the server is still down. Then `server.start()` and wait for the retry.

I agree that this change should come with a test.
