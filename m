From: "m0rg-dev" <m0rg-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vscode`: fails to start on Mac OS
Date: Mon, 29 May 2023 17:36:50 +0000
Message-ID: <234828.c1567375429@nixpkgs.nixlore.dev>
In-Reply-To: <234828@nixpkgs.nixlore.dev>
References: <234828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234828#issuecomment-1567375429
X-GitHub-Login: m0rg-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like #151918 (@Enzime) is probably the culprit here. Just built `vscode` from a local checkout of the commit before that and it works fine (and that also packages VSCode 1.78.2).

That PR looks like it's updating the `vscode` package to replace a bundled utility in the application, which is definitely going to interfere with macOS code signing (presumably the system `rg` binary is the "missing or invalid" sealed resource here). Unfortunately I'm not up to speed on macOS code signing practices to the point of knowing what to do about it...
