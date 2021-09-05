From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hg-commitsigs: init at unstable-2021-01-08
Date: Sun, 05 Sep 2021 09:49:13 +0000
Message-ID: <122318.c913119793@nixpkgs.nixlore.dev>
In-Reply-To: <122318@nixpkgs.nixlore.dev>
References: <122318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122318#issuecomment-913119793
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the excessively slow review - I didn't see this in my GH notifications inbox and I junked all my email at the time.

Since this PR, I've added a "withExtensions" mechanism to the Mercurial derivation to support loading things like this; it works with `hg-evolve` for instance, but not with this one, because this doesn't use the standard Python building mechanism so it doesn't export the attributes it expects.

If you're still interested in this, would you mind switching this to use the standard Python `buildPythonPackage` thing?

You should be able to test it's working with e.g.

```
nix-shell -p '((import ./. {}).mercurial.withExtensions (pm: [ pm.hg-commitsigs ]))' --run "hg --config extensions.commitsigs= help verifysigs"
```
