From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spyder warning "IPython >=7.31.1;<8.0.0 : 8.2.0 (NOK)"
Date: Wed, 01 Jun 2022 13:11:05 +0000
Message-ID: <175249.c1143593728@nixpkgs.nixlore.dev>
In-Reply-To: <175249@nixpkgs.nixlore.dev>
References: <175249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175249#issuecomment-1143593728
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/spyder-ide/spyder/pull/17282
it seems we can simply do
```
    substituteInPlace spyder/dependencies.py \
      --replace 'IPYTHON_REQVER = ">=7.31.1;<8.0.0"' 'IPYTHON_REQVER = ">=7.31.1"'
```
