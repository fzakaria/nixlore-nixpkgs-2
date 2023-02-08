From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Wed, 08 Feb 2023 09:41:44 +0000
Message-ID: <208866.r1288762368@nixpkgs.nixlore.dev>
In-Reply-To: <208866@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#pullrequestreview-1288762368
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This also struggled me when I was packaging Tangram 2.0. `gjspack` didn't print anything when its subprocesses failed. We definitely want to PR the upstream to make it verbose. But for now, I did a `cd $(mktemp -d); nix-shell ~/code/nixpkgs -A workbench -c genericBuild` and edited the `gjspack.js` embedded in `../troll/gjspack/bin/gjspack.src.gresource` to make it print failed commands (Hint: the `transform` function), and this is what I got:

```
/nix/store/2p9zl4sz7ndvi5qm5fb760k8irnnwkn8-blueprint-compiler-0.6.0/bin/blueprint-compiler compile /tmp/tmp.k1H4QyMpRE/source/src/window.blp
/nix/store/2p9zl4sz7ndvi5qm5fb760k8irnnwkn8-blueprint-compiler-0.6.0/bin/blueprint-compiler compile /tmp/tmp.k1H4QyMpRE/source/src/widgets/CodeView.blp
```

And running them manually I can tell it's because you missed these two dependencies.
