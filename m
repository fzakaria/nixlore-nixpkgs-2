From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] better lxd support
Date: Wed, 28 Apr 2021 03:25:03 +0000
Message-ID: <120965.c828113362@nixpkgs.nixlore.dev>
In-Reply-To: <120965@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965#issuecomment-828113362
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the equivalent to adding this in nixOS?

systemd.extraConfig doesn't seem to be right (still getting errors in unprivileged). I can't use environment.etc because systemd/service is managed by the generateUnits function (and adding it there results in a build error as it's .source to a read-only path)

```
/etc/systemd/system/service.d/lxc.conf

[Service]
ProtectProc=default
ProtectControlGroups=no
ProtectKernelTunables=no
```
