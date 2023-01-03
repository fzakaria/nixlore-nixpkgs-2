From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty leaks packages into system environment
Date: Tue, 03 Jan 2023 16:44:22 +0000
Message-ID: <171972.c1369989323@nixpkgs.nixlore.dev>
In-Reply-To: <171972@nixpkgs.nixlore.dev>
References: <171972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171972#issuecomment-1369989323
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If hardcoding paths to avoid the need to wrap isn't feasible, another option would be to patch the location where kitty starts the shell or other program it's supposed to run inside the terminal, and run it with an "unwrapper" script. Since the "unwrapper" script would be part of the kitty package, it would know, character for character, what was done by the wrapper, so undoing it cleanly shouldn't be hard.

See also: #186243
