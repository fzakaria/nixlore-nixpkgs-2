From: "cornedor" <cornedor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Beam modules throw `bus error` in aarch64-darwin on macOS 14 Sonoma
Date: Tue, 17 Oct 2023 06:08:13 +0000
Message-ID: <258100.c1765729299@nixpkgs.nixlore.dev>
In-Reply-To: <258100@nixpkgs.nixlore.dev>
References: <258100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258100#issuecomment-1765729299
X-GitHub-Login: cornedor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it is fixed. When running using nix-shell I still get the error, but using `nix shell nixpkgs#erlfmt` it's fine.

```
nix on  main [!?]
❯ nix-shell -p erlfmt.out --run 'erlfmt --version'
/private/tmp/nix-shell-2037-0/rc: line 3:  2045 Bus error: 10           erlfmt --version

nix on  main [!?]
❯ nix shell nixpkgs#erlfmt

nix on  main [!?]
❯ erlfmt --version
erlfmt version 1.2.0

```
