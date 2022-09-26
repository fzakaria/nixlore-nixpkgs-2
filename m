From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-terminal: Fix terminal freeze when closing in GLib 2.73.2+
Date: Mon, 26 Sep 2022 03:03:03 +0000
Message-ID: <192910.rc979525232@nixpkgs.nixlore.dev>
In-Reply-To: <192910.rc979479963@nixpkgs.nixlore.dev>
References: <192910@nixpkgs.nixlore.dev> <192910.rc979479963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192910#discussion_r979525232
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

Hmm, I am not sure what does send `SIGHUP` to other jobs on terminal closing, though. Maybe the shell receives `SIGHUP` and `SIGTERM` from this and then invokes `SIGHUP` on all its jobs? Or it is handled by VTE? Weirdly, if I run just `ping google.com &`, closing the tab does not terminate the process, even though it does not mask `SIGHUP` (I can kill it with `pkill ping -HUP`). :confused:
