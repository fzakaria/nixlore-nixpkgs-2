From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondir: init at 0.2.3
Date: Thu, 15 Jun 2023 08:08:43 +0000
Message-ID: <236218.c1592569618@nixpkgs.nixlore.dev>
In-Reply-To: <236218@nixpkgs.nixlore.dev>
References: <236218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236218#issuecomment-1592569618
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @drupol

the reason I use this is that `direnv` doesn't support introducing functions in the running shell. 

For example, I have a node project that uses yarn. Were I to run the first-time setup commands (install my specific `yarn` version and the `yarn` dependencies) every time I entered the dev env with `nix-shell`, it would take a few seconds each time. For heavier projects like rust projects, I would only want to run the setup function once.

> direnv is not loading the .envrc into the current shell. It’s creating a new bash sub-process to load the stdlib, direnvrc and .envrc, and only exports the environment diff back to the original shell. This allows direnv to record the environment changes accurately and also work with all sorts of shells. It also means that aliases and functions are not exportable right now.

source: https://direnv.net/

`direnv` evaluates `mkDerivation.shellHook` in a subshell however --> `_my_setup() {....}` is not available in the running shell.

I'm not entirely sure how `ondir` works, but it runs something like `eval $(ondir .....)` when you change directories and instead of doing some environmental extraction magic, I can just run `nix-shell` in the directory, have my setup function and whatever else I decide to put in the shell hook.

With `direnv` I'd have to work around this shortcoming
