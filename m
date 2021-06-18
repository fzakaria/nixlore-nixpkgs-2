From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound module: forward-zone generated incorrectly
Date: Fri, 18 Jun 2021 20:17:08 +0000
Message-ID: <127386.c864254063@nixpkgs.nixlore.dev>
In-Reply-To: <127386@nixpkgs.nixlore.dev>
References: <127386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127386#issuecomment-864254063
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm,

I used your nixos fork so I have the exact same version.

Here's my unbound.conf with forward-zone. unbound-checkconf/unbound report a syntax error on line 21, on local-zone. This error doesn't seem to depend at all on which line is after forward-zone. It always reports the line after even if I have something else between it and local-zone
```
server:

  access-control: 127.0.0.0/24 allow
  access-control: 192.168.0.0/24 allow
  access-control: 192.168.1.0/24 allow
  auto-trust-anchor-file: /var/lib/unbound/root.key
  chroot: ""
  directory: /var/lib/unbound
  do-daemonize: no
  interface: 127.0.0.1
  interface: ::1
  ip-freebind: yes
  pidfile: ""
  tls-cert-bundle: /etc/ssl/certs/ca-certificates.crt
  username: unbound
domain-insecure: "lan"
forward-zone:
  forward-addr: 1.1.1.1
  name: .

local-zone: "lan." static
remote-control:
  control-cert-file: /var/lib/unbound/unbound_control.pem
  control-enable: no
  control-interface: 127.0.0.1
  control-interface: ::1
  control-key-file: /var/lib/unbound/unbound_control.key
  server-cert-file: /var/lib/unbound/unbound_server.pem
  server-key-file: /var/lib/unbound/unbound_server.key
```

When I remove the forward-zone directive from nixpkgs i get:
```
server:

  access-control: 127.0.0.0/24 allow
  access-control: 192.168.0.0/24 allow
  access-control: 192.168.1.0/24 allow
  auto-trust-anchor-file: /var/lib/unbound/root.key
  chroot: ""
  directory: /var/lib/unbound
  do-daemonize: no
  interface: 127.0.0.1
  interface: ::1
  ip-freebind: yes
  pidfile: ""
  tls-cert-bundle: /etc/ssl/certs/ca-certificates.crt
  username: unbound
domain-insecure: "lan"

local-zone: "lan." static
remote-control:
  control-cert-file: /var/lib/unbound/unbound_control.pem
  control-enable: no
  control-interface: 127.0.0.1
  control-interface: ::1
  control-key-file: /var/lib/unbound/unbound_control.key
  server-cert-file: /var/lib/unbound/unbound_server.pem
  server-key-file: /var/lib/unbound/unbound_server.key
```
which is accepted by unbound

Although I notice 1.1.1.1 is different  from your entries, I see the same syntax error if replaced with 1.1.1.1@853#cloudflare-dns.com as you have it
