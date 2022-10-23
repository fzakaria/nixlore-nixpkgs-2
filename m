From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: fix startup failure caused by improper SystemCallFilter
Date: Sun, 23 Oct 2022 09:02:26 +0000
Message-ID: <197302.rc1002670769@nixpkgs.nixlore.dev>
In-Reply-To: <197302.patch.8b4b334a6680@nixpkgs.nixlore.dev>
References: <197302@nixpkgs.nixlore.dev> <197302.patch.8b4b334a6680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197302#discussion_r1002670769
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -116,7 +116,7 @@ in
>          RestrictRealtime = true;
>          RestrictSUIDSGID = true;
>          SystemCallArchitectures = "native";
> -        SystemCallFilter = [ "@system-service" "~@privileged" "~@resources" ];
> +        SystemCallFilter = [ "@system-service" ];

Is `@privileged` also needed? If so, for what?

```
❯ systemd-analyze syscall-filter @privileged
@privileged
    # All system calls which need super-user capabilities
    @chown
    @clock
    @module
    @raw-io
    @reboot
    @swap
    _sysctl
    acct
    bpf
    capset
    chroot
    fanotify_init
    fanotify_mark
    nfsservctl
    open_by_handle_at
    pivot_root
    quotactl
    setdomainname
    setfsuid
    setfsuid32
    setgroups
    setgroups32
    sethostname
    setresuid
    setresuid32
    setreuid
    setreuid32
    setuid
    setuid32
    vhangup
