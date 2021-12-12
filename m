From: "eljojo" <eljojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot forward ports; iptables does not recognize `--to-destination` option
Date: Sun, 12 Dec 2021 04:21:05 +0000
Message-ID: <120069.c991832709@nixpkgs.nixlore.dev>
In-Reply-To: <120069@nixpkgs.nixlore.dev>
References: <120069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120069#issuecomment-991832709
X-GitHub-Login: eljojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey everyone, I had a similar issue. The following solved the problem and helped me keep the locked modules settings enabled:

```
  config.boot.kernelModules = [
          "iptable_nat"
          "iptable_filter"
          "xt_nat"
  ];
```
