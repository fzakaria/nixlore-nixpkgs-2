From: "dz0ny" <dz0ny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ExecStartPre can only be overridden, not modified
Date: Wed, 21 Sep 2022 11:37:11 +0000
Message-ID: <106307.c1253581449@nixpkgs.nixlore.dev>
In-Reply-To: <106307@nixpkgs.nixlore.dev>
References: <106307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106307#issuecomment-1253581449
X-GitHub-Login: dz0ny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One example in case you need to override a list with a string
```
    systemd.services.haproxy.serviceConfig.ExecStartPre = lib.mkBefore [
      "/run/current-system/systemd/bin/systemctl start haproxy-update-blocklist"
    ];

```
correctly produces 
```
ExecStartPre={ path=/run/current-system/systemd/bin/systemctl ; argv[]=/run/current-system/systemd/bin/systemctl start haproxy-up>
ExecStartPre={ path=/nix/store/y41s1vcn0irn9ahn9wh62yx2cygs7qjj-coreutils-8.32/bin/ln ; argv[]=/nix/store/y41s1vcn0irn9ahn9wh62yx>
ExecStartPre={ path=/run/haproxy/haproxy ; argv[]=/run/haproxy/haproxy -c -f /nix/store/iiy9k1r69rl1wv1c577lx55iaf3aqj22-haproxy.>
```
