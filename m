From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-rust: enable more optional features
Date: Mon, 20 Feb 2023 02:23:54 +0000
Message-ID: <214126.c1436211233@nixpkgs.nixlore.dev>
In-Reply-To: <214126@nixpkgs.nixlore.dev>
References: <214126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214126#issuecomment-1436211233
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao I believe this commit brakes optional features.

After:

```
$ nix path-info github:nixos/nixpkgs/794d06eca234ba2c1a75e37b8f9c11d7cf9e100b#shadowsocks-rust
/nix/store/s7ih29d44fn9ihhybvc9vyqdjysl3qjm-shadowsocks-rust-1.15.2
$ sudo /nix/store/s7ih29d44fn9ihhybvc9vyqdjysl3qjm-shadowsocks-rust-1.15.2/bin/sslocal -c /etc/shadowsocks/config.json
loading config "/etc/shadowsocks/config.json", `protocol` invalid, unrecognized protocol tun
```

Before:

```
~/src/nixpkgs $ git rev-parse 794d06eca234ba2c1a75e37b8f9c11d7cf9e100b~                                     
55df49ae73c3144350f131c1f3c86b61c4b5c881
$ nix path-info github:nixos/nixpkgs/55df49ae73c3144350f131c1f3c86b61c4b5c881#shadowsocks-rust
/nix/store/r1j9p3s01aqw8l3hsb5n5mfjgxiv1fas-shadowsocks-rust-1.15.2
$ sudo /nix/store/r1j9p3s01aqw8l3hsb5n5mfjgxiv1fas-shadowsocks-rust-1.15.2/bin/sslocal -c /etc/shadowsocks/config.json
2023-02-20T10:22:18.342192+08:00 INFO  shadowsocks local 1.15.2 build 2023-01-29T18:55:04.569495+00:00
2023-02-20T10:22:18.343002+08:00 INFO  shadowsocks tun device utun99, mode tcp_only
```
