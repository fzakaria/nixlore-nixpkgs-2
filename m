From: "DarthPJB" <DarthPJB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs run from nix develop cannot launch terminal or extensions with binaries
Date: Wed, 21 Dec 2022 13:07:28 +0000
Message-ID: <169464.c1361291917@nixpkgs.nixlore.dev>
In-Reply-To: <169464@nixpkgs.nixlore.dev>
References: <169464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169464#issuecomment-1361291917
X-GitHub-Login: DarthPJB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case this is helpful, I only see this issue when most of my packages are from one branch (e.g. 22.05) and my vscode-fhs is from unstable. When using vscode-fhs from 22.05 also, I don't see this issue.

I can very much confirm this is the case - I switched my project flake to use unstable and the default vscode.fhs environment worked correctly.


I'm going to thus suppose that vscode.fhs (running from my nixos-unstable system) is linked against a different glibc, or potentially built with a different gcc.

I personally can't think of any potential fix besides running vscode.fhs from the project-shell to get a matching version.
