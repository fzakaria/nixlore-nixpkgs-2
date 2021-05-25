From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: 9.1 -> 9.2
Date: Tue, 25 May 2021 20:35:15 +0000
Message-ID: <123082.c848241954@nixpkgs.nixlore.dev>
In-Reply-To: <123082@nixpkgs.nixlore.dev>
References: <123082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123082#issuecomment-848241954
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything used in unixtools still builds on darwin:

```console
$ nix-build -A netbsd.getent -A netbsd.column -A netbsd.getconf -A netbsd.locale --keep-going
/nix/store/wa6lwkxzr3fifnrlnqj2bny4kcv20g24-getent-netbsd-9.2
/nix/store/sfvgg9979jxvsml68dapdiphadknz703-column-netbsd-9.2
/nix/store/aalcbss14c83vj90chly65dcal0pyixv-getconf-netbsd-9.2
/nix/store/x87sryn46dwyyl9ay2sv2z9bffp8h6bb-locale-netbsd-9.2
```

The failures are like before on darwin: libterminfo doesn't build and neither does uudecode.
