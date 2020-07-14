From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-2: parameterized systemd executable
Date: Tue, 14 Jul 2020 12:29:24 +0000
Message-ID: <93110.c658151374@nixpkgs.nixlore.dev>
In-Reply-To: <93110@nixpkgs.nixlore.dev>
References: <93110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93110#issuecomment-658151374
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option name and description are misleading, since this is not a program but a shell fragment that gets concatenated after `exec`. It might be better to name it `startSystemd` or something like that (with default value `exec systemd`). `PATH=... LOCALE_ARCHIVE=...` could be split from the `exec` so it's easier to inject arbitrary shell code to run before systemd.

A more general solution would be to modularize the stage 2 script similar to the activation script, such that the script fragment that starts systemd gets ordered after all other fragments. But that's probably a bit overkill.
