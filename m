From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 113.0.5672.126 -> 114.0.5735.90
Date: Tue, 06 Jun 2023 06:09:54 +0000
Message-ID: <235970.c1577973893@nixpkgs.nixlore.dev>
In-Reply-To: <235970@nixpkgs.nixlore.dev>
References: <235970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235970#issuecomment-1577973893
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I experienced the warning myself:

> trace: warning: chromium: ungoogled version 114.0.5735.90 is newer than a conditional bounded at 114. You can safely delete it.

This got me thinking... with your change, the warning will just be gone, right? The proper solution is to remove the version checks from the nix expressions though, e.g.

```
lib.optionals (chromiumVersionAtLeast "114") [
      libevdev
 ]
```

can be simplified to `[ libevdev ]` (and even moved up into the previous list). ungoogled-chromium is (almost) always the last chromium derivate which receives an update, so I think the check makes sense to make us aware of such bounds.
