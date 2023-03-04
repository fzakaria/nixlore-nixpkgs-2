From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: 252.5 -> 253
Date: Sat, 04 Mar 2023 00:01:31 +0000
Message-ID: <216826.c1454282492@nixpkgs.nixlore.dev>
In-Reply-To: <216826@nixpkgs.nixlore.dev>
References: <216826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216826#issuecomment-1454282492
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rolling back, at least with these cherrypicked into master, I get failures in the `nixosTests.systemd-initrd-shutdown` tests.

Things like
```
[ 0.576734] (sd-g[65]: Failed to overmount /tmp/: No such file or directory
```

and

```
machine # [ 0.646526] systemd[1]: Failed to fork off sandboxing environment for executing generators: Protr
```

I don't see these with 252, so this needs some further testing.
