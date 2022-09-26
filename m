From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-terminal: Fix terminal freeze when closing in GLib 2.73.2+
Date: Mon, 26 Sep 2022 02:52:13 +0000
Message-ID: <192910.rc979521939@nixpkgs.nixlore.dev>
In-Reply-To: <192910.rc979479963@nixpkgs.nixlore.dev>
References: <192910@nixpkgs.nixlore.dev> <192910.rc979479963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192910#discussion_r979521939
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/elementary-terminal/partly-revert-ad127db.patch b/pkgs/desktops/pantheon/apps/elementary-terminal/partly-revert-ad127db.patch
> @@ -0,0 +1,22 @@
> [...]
> +                 Posix.kill (this.child_pid, Posix.Signal.HUP);
> +                 Posix.kill (this.child_pid, Posix.Signal.TERM);
> +                 Thread.usleep (100);
> ++                if (++tries >= 5)
> ++                    break;
> +             }
> ++            if (Posix.kill (this.child_pid, 0) != -1)
> ++                Posix.kill (this.child_pid, Posix.Signal.KILL);

Testing `nohup yes > /dev/null &` and closing the tab, the process keeps running even with the `SIGKILL` so it probably is not considered a child process. When I run it without `&` I get a confirmation prompt upon trying to close the tab and clicking close will indeed terminate it. So I guess the `SIGKILL` will be only used for this prompt and it makes sense there.
