From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscx/ms-vsliveshare-vsliveshare: 1.0.2902 -> 1.0.3629
Date: Fri, 12 Feb 2021 21:24:50 +0000
Message-ID: <112909.c778463348@nixpkgs.nixlore.dev>
In-Reply-To: <112909@nixpkgs.nixlore.dev>
References: <112909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112909#issuecomment-778463348
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it why it stopped working for me. Even with this I can't make it work (it used to).
> 
> ```
> [29243:0212/192431.609953:INFO:CONSOLE(25)] "%cTRACE color: #888 Error: ENOENT: no such file or directory, open '/nix/store/15gdwjpd10qnah9ibf22vald3k8x0sng-vscode-1.53.2/lib/vscode/resources/app/extensions/node_modules/package.json'", source: file:///nix/store/15gdwjpd10qnah9ibf22vald3k8x0sng-vscode-1.53.2/lib/vscode/resources/app/out/vs/code/electron-browser/sharedProcess/sharedProcessMain.js (25)
> ```
> 
> How do you configure it ?

Sounds like one of the programs is not patchelfd correctly fails to execute. If you setup nix-ld it might print what program it was trying to execute: https://github.com/Mic92/nix-ld
also `strace -f -e execve code` should work.
