From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.skellock.just: init at 2.0.0
Date: Tue, 08 Mar 2022 03:09:57 +0000
Message-ID: <161294.r902496464@nixpkgs.nixlore.dev>
In-Reply-To: <161294@nixpkgs.nixlore.dev>
References: <161294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161294#pullrequestreview-902496464
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry, this got lost in my inbox. I pushed more changes hope you don't mind. Diff LGTM if ofborg is happy.

I tested the syntax highlighting myself but didn't test other things, as you didn't check any of the `Built on platform(s)` items (on the PR description), maybe you will wish to test the package yourself, you can do it by
```
nix-build -I nixpkgs=. -E 'with import <nixpkgs> { config= { allowUnfree = true; }; }; vscode-with-extensions.override { vscodeExtensions = with vscode-extensions; [ skellock.just ]; }'
```
A note that https://github.com/skellock/vscode-just has no development since 2017, maybe you will wish to look for some active forks or replacements.

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
