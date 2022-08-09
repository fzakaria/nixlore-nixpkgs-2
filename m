From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: GameScope
Date: Tue, 09 Aug 2022 18:57:57 +0000
Message-ID: <162562.c1209762083@nixpkgs.nixlore.dev>
In-Reply-To: <162562@nixpkgs.nixlore.dev>
References: <162562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162562#issuecomment-1209762083
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `gamescope` in various cases, here are the results:

- on X: I can run commands/games through gamescope
- on X: I failed to run steam games with gamescope (error message about /tmp/.X11-unix ownership)
- on X: I failed to run lutris games with gamescope (same error as with steam)
- on X: I can start steam or lutris in gamescope so the games inherits the environment, it's not practical at all

- on wayland: same results than with X

- on bare wayland without using a display manager: I can use gamescope with Lutris
- on bare wayland without using a display manager: Steam games with gamescope in the launcher options are running, but no window are displayed...

tested with intel GPU and nvidia dedicated GPU on NixOS unstable

For the intel GPU, sometimes there are corruption in the image, using `INTEL_DEBUG=noccs` environment variable solve this issue. This is tracked in gamescope repository issues.
