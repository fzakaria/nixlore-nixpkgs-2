From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add AF_UNIX to allowed address families
Date: Sun, 10 Dec 2023 13:20:03 +0000
Message-ID: <259846.c1848963910@nixpkgs.nixlore.dev>
In-Reply-To: <259846@nixpkgs.nixlore.dev>
References: <259846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259846#issuecomment-1848963910
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nah, this is probably not the issue. The golang `pkg/net` has support for `fe80::1%ifname` syntax, it's explicitly mentioned in the [docs](https://pkg.go.dev/net@go1.21.5#Dial), and their unit tests for their `resolv.conf` parser also have an example for it: https://github.com/golang/go/blob/46ea4ab5cb87e9e5d443029f5f1a4bba012804d3/src/net/dnsconfig_unix_test.go#L26
