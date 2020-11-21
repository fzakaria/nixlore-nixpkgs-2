From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add freeciv service
Date: Sat, 21 Nov 2020 16:00:58 +0000
Message-ID: <104460.rc528211731@nixpkgs.nixlore.dev>
In-Reply-To: <104460.rc528203893@nixpkgs.nixlore.dev>
References: <104460@nixpkgs.nixlore.dev> <104460.rc528203893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104460#discussion_r528211731
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/freeciv.nix b/nixos/modules/services/games/freeciv.nix
> @@ -0,0 +1,190 @@
> [...]
> +      description = "Freeciv Service";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment.HOME = "/var/lib/freeciv";
> +      serviceConfig = {
> +        Restart = "on-failure";
> +        RestartSec = "5s";
> +        #StandardInput = "fd:freeciv.socket";

Reading the [manual](https://www.freedesktop.org/software/systemd/man/systemd.exec.html), `StandardInput = "fd:freeciv.socket"` looks more correct than `StandardInput = "socket"` which is said to be "_valid in socket-activated services only_", but works nonetheless.
At some point I hit the error mentionned [here](https://blogs.gentoo.org/marecki/2020/09/16/console-bound-systemd-services-the-right-way/), and maybe using `"socket"` somehow fixed it like said in this blog post, but I don't remember well enough:

> Failed to load a named file descriptor: No such file or directory

Now I am unable to reproduce it, maybe this was a remnant socket file, I don't know, but if this happens again `"socket"` should be tried.
