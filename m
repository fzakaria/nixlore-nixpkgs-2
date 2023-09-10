From: "StarLederer" <StarLederer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode is missing code-tunnel binary
Date: Sun, 10 Sep 2023 13:25:51 +0000
Message-ID: <250794.c1712814012@nixpkgs.nixlore.dev>
In-Reply-To: <250794@nixpkgs.nixlore.dev>
References: <250794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250794#issuecomment-1712814012
X-GitHub-Login: StarLederer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I am getting the same error and I actually think I know what is causing it, and might have an idea how we can fix it.

Turns out code-server binary is not an ld binary and it is not what is causing the error but there is another known issue with it which is the built-in node binary that comes with code-server. [This project](https://github.com/nix-community/nixos-vscode-server) attempts to fix this issue system-wide but we can't use it because it creates a system service to monitor paths where this node might get installed and intercepts that. The project is also designed primarily for [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) in which we have no control over the installing client and cannot patch it.

Luckily we don't have this limitation for tunnels which I think allows us to fix this in source.I looked through the file that you sent and I think something like the following might be worth a try.

![image](https://github.com/NixOS/nixpkgs/assets/55361752/8d9ff7b4-79ef-46f2-b243-d09e98576fd4)

I didn't run this code yet so no idea if it works or even compiles but I hope it can be helpful to you. I am assuming you know a bit of Rust and have time to do this but let me know if you would like me to try to get that code to run instead. I might be slow to respond but I am happy to help!
