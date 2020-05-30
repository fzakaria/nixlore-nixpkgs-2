From: "justin-gerhardt" <justin-gerhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode: fix #76427 fallout
Date: Sat, 30 May 2020 20:01:01 +0000
Message-ID: <89196.c636377278@nixpkgs.nixlore.dev>
In-Reply-To: <89196@nixpkgs.nixlore.dev>
References: <89196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89196#issuecomment-636377278
X-GitHub-Login: justin-gerhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/76427 seems have undone the changes from https://github.com/NixOS/nixpkgs/commit/bb24fafbfad04cd23431de14176cdc581a906f66 (It was commited before https://github.com/NixOS/nixpkgs/commit/bb24fafbfad04cd23431de14176cdc581a906f66 was merged) to vscode-utils.nix but didn't touch  pkgs/applications/editors/vscode/with-extensions.nix. 
Your commit hardcodes the path as https://github.com/NixOS/nixpkgs/blob/0717848d7bb5adb01c7a9f293ed07676099de6f2/pkgs/applications/editors/vscode/with-extensions.nix#L73
but "vscode" isn't guaranteed in the current version
https://github.com/NixOS/nixpkgs/blob/319418f226ea214c3852c172e600fb8cd2aa79d9/pkgs/misc/vscode-extensions/vscode-utils.nix#L28


As far as I can tell reverting the changes from https://github.com/NixOS/nixpkgs/commit/bb24fafbfad04cd23431de14176cdc581a906f66 wasn't deliberate. Either reapplying https://github.com/NixOS/nixpkgs/commit/bb24fafbfad04cd23431de14176cdc581a906f66 to update vscode-utils.nix or reverting https://github.com/NixOS/nixpkgs/commit/bb24fafbfad04cd23431de14176cdc581a906f66 changes to with-extensions.nix seems like a better course of action
