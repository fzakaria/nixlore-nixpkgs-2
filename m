From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-user-dirs is currently broken (Freedesktop, NixOS desktop)
Date: Fri, 24 Mar 2023 03:22:28 +0000
Message-ID: <221604.c1482196174@nixpkgs.nixlore.dev>
In-Reply-To: <221604@nixpkgs.nixlore.dev>
References: <221604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221604#issuecomment-1482196174
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar sorry to disturb you - I found the reason: xdg-user-dirs-update must be called after first login of the user.  It is not invoked. I don't know who is supposed to call it, but after calling it manually - all directories appeared and I am very sure that user is not supposed to do this manually.

I have updated the bug description.


`/run/current-system/sw/etc/xdg/user-dirs.conf` explicitly mentions this should happen, but doesn't:
```
# This controls the behaviour of xdg-user-dirs-update which is run on user login
# You can also have per-user config in ~/.config/user-dirs.conf, or specify
# the XDG_CONFIG_HOME and/or XDG_CONFIG_DIRS to override this"
```
