From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.9.0 -> 3.12.0
Date: Mon, 01 Nov 2021 05:31:11 +0000
Message-ID: <143930.c955946109@nixpkgs.nixlore.dev>
In-Reply-To: <143930@nixpkgs.nixlore.dev>
References: <143930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143930#issuecomment-955946109
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason it seems to ignore `"terminal.integrated.shell.linux"` and I have to explicitly override the zsh profile.
> 

It looks like `terminal.integrated.shell.linux` has been deprecated sometime in between code-server 3.9.0 (VS Code v1.52.1) and (VS Code v1.60.0), so I wouldn't be surprised if it got broken somewhere upstream: https://github.com/microsoft/vscode/blob/621f3bcc0b604901566daa7885c5546413bff4ea/src/vs/platform/terminal/common/terminalPlatformConfiguration.ts#L73

It looks like the workaround you found is the intended replacement, potentially setting `terminal.integrated.defaultProfile.linux` to your "zsh" profile too.
