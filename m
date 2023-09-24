From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Sun, 24 Sep 2023 20:59:25 +0000
Message-ID: <254798.c1732668105@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1732668105
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Discord doesn't seem to have an update for this. Unless you have some evidence otherwise, I'm fairly sure it's still vulnerable to this CVE. Please get upstream to fix their security vulnerabilities.

Using `discordPackage.override {withVencord = true; withOpenASAR = true;}` and then checking the output of `navigator.userAgent` by opening DevTools (Ctrl+Shift+I)

- `discordPackage = discord-canary;`: `Electron/22.3.24` <- patched according to GH security advisory
- `discordPackage = discord-ptb;`: `Electron/22.3.24` <- patched according to GH security advisory
- `discordPackage = discord;`: `Electron/22.3.12` <- vulnerable?

Tested on `github:NixOS/nixpkgs/e35dcc04a3853da485a396bdd332217d0ac9054f`
