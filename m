From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.24.1+k3s1 -> 1.24.2+k3s1
Date: Tue, 28 Jun 2022 12:51:54 +0000
Message-ID: <179412.c1168682587@nixpkgs.nixlore.dev>
In-Reply-To: <179412@nixpkgs.nixlore.dev>
References: <179412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179412#issuecomment-1168682587
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is wrong in the update script:

```
error: hash mismatch in fixed-output derivation '/nix/store/rc0dbxccjfzwdc2k4ylzckyh4cpfpj9l-k3s.drv':
         specified: sha256-kyyLRaR9GJY+p+hdwl5IS2iSXCOHUMXO39WncR1PV8I=
            got:    sha256-BWGqyU6OBSYgsW1p5kh4tBqwav5u+3P34tZYSZYW47Y=
```
From:
`k3sRepoSha256 = "1hjp9wfp39ymvz7cal474df94s2b91gc4pg8lwz9c63xli2qnb4k";`

As update script isn't using `hash SRI`, it needs conversion (`nix hash to-sri --type sha256 ${HASH}`)

$ nix hash to-sri --type sha256 1hjp9wfp39ymvz7cal474df94s2b91gc4pg8lwz9c63xli2qnb4k

Outputs: `sha256-kyyLRaR9GJY+p+hdwl5IS2iSXCOHUMXO39WncR1PV8I=`

Which matches with `k3sRepoSha256`, and points to:

https://github.com/NixOS/nixpkgs/blob/567bcc9216a31d4431784b844148ec2f9c2fc45a/pkgs/applications/networking/cluster/k3s/update.sh#L26

Question: Why hash is wrong here?

I'm currently ill so I'm not promising any fix until I get better.
