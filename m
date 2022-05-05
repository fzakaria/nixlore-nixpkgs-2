From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minizinc IDE cannot start due to Qt error
Date: Thu, 05 May 2022 00:57:48 +0000
Message-ID: <170790.c1118068729@nixpkgs.nixlore.dev>
In-Reply-To: <170790@nixpkgs.nixlore.dev>
References: <170790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170790#issuecomment-1118068729
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think minizincide needs `wrapQtAppsHook` added to `nativeBuildInputs`, and its use of `wrapProgram` replaced by `wrapQtApp`. I'm no expert on Qt in nixpkgs, but this works for me.

At least, I can run the IDE if I patch nixpkgs that way at version e1118817a12dba39081d9e70ae52dd38aa184c2e, from April 12th. Hydra hasn't been able to build qtwebengine since then and I'm not going to wait for that to build locally.

Even with the IDE running, there are no solvers available; see #104409.
