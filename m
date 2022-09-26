From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-terminal: Fix terminal freeze when closing in GLib 2.73.2+
Date: Mon, 26 Sep 2022 02:23:07 +0000
Message-ID: <192910.rc979513066@nixpkgs.nixlore.dev>
In-Reply-To: <192910.rc979479963@nixpkgs.nixlore.dev>
References: <192910@nixpkgs.nixlore.dev> <192910.rc979479963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192910#discussion_r979513066
X-GitHub-Login: bobby285271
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

Yeah I think we can remove these two lines. Is nohup still affected in 26217a89ed9478c12667ff16ce879da48120a9fd? I actually thought term_ps only handle the shell itself and I thought nohup will transfer the protected process when it sees the parent go away.
