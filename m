From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.latex2mathml: init at 3.75.2
Date: Tue, 04 Apr 2023 00:53:34 +0000
Message-ID: <224166.c1495189848@nixpkgs.nixlore.dev>
In-Reply-To: <224166@nixpkgs.nixlore.dev>
References: <224166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224166#issuecomment-1495189848
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this command and worked.
```
nix-shell -p 'python310.withPackages(ps: with ps; [latex2mathml])' -I nixpkgs=. --pure --run "python -c 'import latex2mathml.converter; print(latex2mathml.converter.convert(\"x^2\"))'"
```

But you are right, we actually need the additional `setuptools` dependency to run the `latex2mathml` command.
Thanks!
