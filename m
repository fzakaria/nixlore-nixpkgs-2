From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unityhub on unstable(3.4.2) can't open Unity Editor 2019.4.39f1
Date: Mon, 26 Jun 2023 01:36:23 +0000
Message-ID: <236381.c1606405583@nixpkgs.nixlore.dev>
In-Reply-To: <236381@nixpkgs.nixlore.dev>
References: <236381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236381#issuecomment-1606405583
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Man this was such an easy problem to solve, the 2019 version of the editor simply depended on some extra libraries that the newer version no longer depend on. I'll list them here so you can add them temporarily, and I'll also update the package to include them.
```
xorg.libXi
xorg.libXrender
gnome2.GConf
libcap
```

For future reader's reference, because the unityhub log didn't include which libraries we were missing, I instead manually ran the editor from the FHS env directly. To find the path to the FHS env, I usually `vim` the `unityhub` binary, which is a simple wrapper that runs the real binary with the FHS env, so you can just copy the path to the FHS env from there.

Perhaps I'll add a simple run script that does something similar to `steam-run`, which can help with debugging these issues, and could also be useful for launching dev tools and such.

I'll keep this issue open until I get extra confirmation this works, and the extra libraries are added to the main package.
