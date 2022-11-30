From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: need ping from inetutils on darwin
Date: Wed, 30 Nov 2022 17:11:27 +0000
Message-ID: <202277.c1332484480@nixpkgs.nixlore.dev>
In-Reply-To: <202277@nixpkgs.nixlore.dev>
References: <202277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202277#issuecomment-1332484480
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg resholve update is merged, so you should be able to use `fix.ping = true` to get resholve to go ahead and try to resolve the ping command.

I noticed while discussing with David that (AFAICT) the ~regression here happened in https://github.com/peterhoeg/nixpkgs/commit/70220e79b1b413a9c1e50aab24922b345f839c1a, which undid the hard-set `EMAIL_CONN_TEST=n` that you added back in https://github.com/NixOS/nixpkgs/pull/23265/commits/1c466059d187b13665d258dbb4daafbcb4d557ec.

Since I've been able to use the Nix-built ping commands without the setuid wrapper, I suspect that only some flags in ping require setuid. Both of the ping commands in `msmtpq` worked fine for me in a pure nix-shell with inetutils on macOS and with both inetutils and iputils on NixOS. I'm not absolutely certain that the ~best fix is using this new resholve option (as opposed to restoring the env), but it seems like the right path if I'm not missing anything.
