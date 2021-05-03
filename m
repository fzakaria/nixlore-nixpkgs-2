From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ulauncher throws an error on launch
Date: Mon, 03 May 2021 06:07:22 +0000
Message-ID: <119350.c831042547@nixpkgs.nixlore.dev>
In-Reply-To: <119350@nixpkgs.nixlore.dev>
References: <119350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119350#issuecomment-831042547
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seemed to work for maintainers thus it was the end of that story

Hello @gytis-ivaskevicius, ulauncher package maintainer here. This definitely shouldn't be the end of the story. I do want to get these issues fixed.

The problem is that ulauncher wants to store paths to its assets in a config file within `$HOME`. Typically we'd just let it use `/nix/store` paths for everything, but that would cause ulauncher to break if we update the derivation then garbage-collect the old paths in `/nix/store`.

---

I also use Rofi right now, and it works. But I really want the plugin ecosystem of Ulauncher, so I'm motivated to fix this situation.

Perhaps we could modify the current package to allow decoratively specifying the settings.json file contents (like `vscode-with-extensions`), which would allow the package to be used without messing with system state?

Maybe we could even create something like `ulauncherPackages` and a NixOS module?
