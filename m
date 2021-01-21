From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TigerVNC: .vncserver-wrapped: couldn't find "xinit" on your PATH.
Date: Thu, 21 Jan 2021 22:55:40 +0000
Message-ID: <109500.c764993943@nixpkgs.nixlore.dev>
In-Reply-To: <109500@nixpkgs.nixlore.dev>
References: <109500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109500#issuecomment-764993943
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In pkgs/tools/admin/tigervnc/default.nix, we list a couple of required packages in the PATH. At the time of writing, these are `xterm twm xsetroot xauth`. The error you pointed out is quickly fixed by adding `xinit` to this list.

However. It appears that the current version of tigervnc expects an `Xsession` file in `/etc/X11`. Hence tigervnc won't work even with this fix. Our tests would have caught this problem -- but unfortunately, I never got around to work on them again, the tests only exist as a pull request (#85214).

I might look into this later, but won't promise anything.
