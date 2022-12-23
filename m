From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-agent: 0.29.0 -> 0.30.1
Date: Fri, 23 Dec 2022 16:22:40 +0000
Message-ID: <207090.c1364093455@nixpkgs.nixlore.dev>
In-Reply-To: <207090@nixpkgs.nixlore.dev>
References: <207090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207090#issuecomment-1364093455
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that it ship logs to grafana and libsystemd is loaded:

```
[root@dev-00:~]# grep libsystemd /proc/38063/maps
7f0dc818f000-7f0dc81a7000 r--p 00000000 103:02 1845643                   /nix/store/9rjdvhq7hnzwwhib8na2gmllsrh671xg-systemd-252.1/lib/libsystemd.so.0.35.0
7f0dc81a7000-7f0dc8234000 r-xp 00018000 103:02 1845643                   /nix/store/9rjdvhq7hnzwwhib8na2gmllsrh671xg-systemd-252.1/lib/libsystemd.so.0.35.0
7f0dc8234000-7f0dc826f000 r--p 000a5000 103:02 1845643                   /nix/store/9rjdvhq7hnzwwhib8na2gmllsrh671xg-systemd-252.1/lib/libsystemd.so.0.35.0
7f0dc826f000-7f0dc827b000 r--p 000df000 103:02 1845643                   /nix/store/9rjdvhq7hnzwwhib8na2gmllsrh671xg-systemd-252.1/lib/libsystemd.so.0.35.0
7f0dc827b000-7f0dc827c000 rw-p 000eb000 103:02 1845643                   /nix/store/9rjdvhq7hnzwwhib8na2gmllsrh671xg-systemd-252.1/lib/libsystemd.so.0.35.0
```
