From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.2.475 -> 1.3.450
Date: Sun, 30 Apr 2023 16:29:40 +0000
Message-ID: <228984.c1529068903@nixpkgs.nixlore.dev>
In-Reply-To: <228984@nixpkgs.nixlore.dev>
References: <228984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228984#issuecomment-1529068903
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked the selftest, but that does not approve the a running state.

```
[nix-shell:~/.cache/nixpkgs-review/pr-228984-1]$ quarto check all

[✓] Checking versions of quarto binary dependencies...
      Pandoc version 2.19.2: OK
ERROR: TypeError: Invalid Version: 1.62.1 compiled with dart2js 2.19.6

TypeError: Invalid Version: 1.62.1 compiled with dart2js 2.19.6
    at new SemVer (file:///nix/store/x397xp0v4an53qly55x1ypd56rxw9q2h-quarto-1.3.340/bin/quarto.js:48566:19)
    at Range.test (file:///nix/store/x397xp0v4an53qly55x1ypd56rxw9q2h-quarto-1.3.340/bin/quarto.js:48976:23)
    at satisfies (file:///nix/store/x397xp0v4an53qly55x1ypd56rxw9q2h-quarto-1.3.340/bin/quarto.js:49193:18)
    at checkVersion (file:///nix/store/x397xp0v4an53qly55x1ypd56rxw9q2h-quarto-1.3.340/bin/quarto.js:104004:14)
    at checkVersions (file:///nix/store/x397xp0v4an53qly55x1ypd56rxw9q2h-quarto-1.3.340/bin/quarto.js:104030:5)
    at eventLoopTick (ext:core/01_core.js:166:11)
    at async check (file:///nix/store/x397xp0v4an53qly55x1ypd56rxw9q2h-quarto-1.3.340/bin/quarto.js:103984:13)
    at async Command.fn (file:///nix/store/x397xp0v4an53qly55x1ypd56rxw9q2h-quarto-1.3.340/bin/quarto.js:104207:5)
    at async Command.execute (file:///nix/store/x397xp0v4an53qly55x1ypd56rxw9q2h-quarto-1.3.340/bin/quarto.js:8437:13)
    at async quarto (file:///nix/store/x397xp0v4an53qly55x1ypd56rxw9q2h-quarto-1.3.340/bin/quarto.js:127535:5)
```
