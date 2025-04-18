From: "shokerplz" <shokerplz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSHD needs network-online target when listenAddress is configured
Date: Fri, 18 Apr 2025 18:15:55 +0000
Message-ID: <105570.c2815964580@nixpkgs.nixlore.dev>
In-Reply-To: <105570@nixpkgs.nixlore.dev>
References: <105570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105570#issuecomment-2815964580
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for anyone looking for solution - it seems like setting net.ipv4.ip_nonlocal_bind = 1 is a universal solution for this problem.
```
boot.kernel.sysctl."net.ipv4.ip_nonlocal_bind" = 1;
```
It allows applications to bind on a non-local address, which is what we need when sshd launches before requested IP/IPs is active.
