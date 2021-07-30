From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: provision a systemd-coredump user
Date: Fri, 30 Jul 2021 13:09:58 +0000
Message-ID: <131948.c889882426@nixpkgs.nixlore.dev>
In-Reply-To: <131948@nixpkgs.nixlore.dev>
References: <131948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131948#issuecomment-889882426
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this PR a spin, and the complaints about the missing `systemd-coredump` user are gone:

```
Jul 30 15:07:05 tp systemd[1]: Started Process Core Dump (PID 1015734/UID 0).
Jul 30 15:07:05 tp systemd-coredump[1015735]: [🡕] Process 1015733 (foo) of user 0 dumped core.
Jul 30 15:07:05 tp sudo[1015732]: pam_unix(sudo:session): session closed for user root
Jul 30 15:07:05 tp systemd[1]: systemd-coredump@11-1015734-0.service: Succeeded.
```

The `systemd-coredump` user has a home directory of `/var/empty`, and after dumping core, there's no files.

The files in `/var/lib/systemd/coredump` are only owned by root.

I think this is fine (?)
