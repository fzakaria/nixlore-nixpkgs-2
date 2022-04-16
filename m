From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unscd: init at 0.53
Date: Sat, 16 Apr 2022 20:07:01 +0000
Message-ID: <124019.rc851666299@nixpkgs.nixlore.dev>
In-Reply-To: <124019.rc851664747@nixpkgs.nixlore.dev>
References: <124019@nixpkgs.nixlore.dev> <124019.rc851664747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124019#discussion_r851666299
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/unscd/0001-adjust-socket-paths-for-nixos.patch b/pkgs/os-specific/linux/unscd/0001-adjust-socket-paths-for-nixos.patch
> @@ -0,0 +1,41 @@
> [...]
> +-#define NSCD_PIDFILE    "/var/run/nscd/nscd.pid"
> +-#define NSCD_DIR        "/var/run/nscd"
> +-#define NSCD_SOCKET     "/var/run/nscd/socket"
> +-#define NSCD_SOCKET_OLD "/var/run/.nscd_socket"
> ++#define NSCD_PIDFILE    "/run/nscd/nscd.pid"
> ++#define NSCD_DIR        "/run/nscd"
> ++#define NSCD_SOCKET     "/run/nscd/socket"
> ++#define NSCD_SOCKET_OLD "/run/nscd/socket_legacy"

Well, as you said, this project is probably dead :). If it isn't I think per the description we would *want* to get rid of the sockets altogether, so this is fine? In other words, the breakage could well be a useful signal.
