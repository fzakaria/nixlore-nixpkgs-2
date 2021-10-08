From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ntpd needs clock_adjtime in seccomp.patch
Date: Fri, 08 Oct 2021 15:49:41 +0000
Message-ID: <140996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140996
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
ntpd is killed shortly after start. strace ends with:

950   select(23, [16 17 18 19 20 21 22], NULL, NULL, NULL) = 1 (in [19])
950   recvmsg(19, {msg_name={sa_family=AF_INET, sin_port=htons(123), sin_addr=inet_addr("x.x.x.x")}, msg_namelen=28 => 16, msg_iov=[{iov_base="..."..., iov_len=2120}], msg_iovlen=1, msg_control=[{cmsg_len=32, cmsg_level=SOL_SOCKET, cmsg_type=SO_TIMESTAMPNS_OLD, cmsg_data={tv_sec=1633704019, tv_nsec=496889991}}], msg_controllen=32, msg_flags=0}, 0) = 48
950   recvmsg(19, {msg_namelen=28}, 0)  = -1 EAGAIN (Resource temporarily unavailable)
950   clock_adjtime(CLOCK_REALTIME,  <unfinished ...>) = ?
950   +++ killed by SIGSYS (core dumped) +++

After adding clock_adjtime to seccomp.patch, ntpd proceeds after the call to clock_adjtime().

Updated seccomp.patch is attached.
[new-seccomp.patch.txt](https://github.com/NixOS/nixpkgs/files/7312596/new-seccomp.patch.txt)

### Steps To Reproduce

Use this config:

  services.ntp = {
    enable = true;
    servers = [ "x.x.x.x" ];
    extraFlags = [ "-g" ];
  };

### Expected behavior
Do not crash.

### Additional context

glibc changed the implementation of adjtimex to use clock_adjtime:

https://sourceware.org/git/?p=glibc.git;a=commit;h=c81aa64e81826c308c4ecbd1982fa086ca6e647b

### Notify maintainers

@edolstra @thoughtpolice

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.70, NixOS, 21.05.3532.aff647e2704 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3532.aff647e2704"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140996
