From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-terminal: Fix terminal freeze when closing in GLib 2.73.2+
Date: Mon, 26 Sep 2022 02:34:12 +0000
Message-ID: <192910.rc979516342@nixpkgs.nixlore.dev>
In-Reply-To: <192910.rc979479963@nixpkgs.nixlore.dev>
References: <192910@nixpkgs.nixlore.dev> <192910.rc979479963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192910#discussion_r979516342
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

I am not really sure, my POSIX knowledge is pretty superficial. Though I would expect that if a process would be harmed by `SIGKILL`, it would already affected by `SIGTERM`, unless `nohup` masks one but not the other. But reading the info page, it looks like it only masks `SIGHUP`.
