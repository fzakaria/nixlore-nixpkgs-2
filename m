From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kneed: init at 0.8.3
Date: Tue, 16 May 2023 09:17:31 +0000
Message-ID: <232086.c1549300817@nixpkgs.nixlore.dev>
In-Reply-To: <232086@nixpkgs.nixlore.dev>
References: <232086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232086#issuecomment-1549300817
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with nix-shell and imports work 🤷‍♂️ 

```
$ nix-shell -p 'python310.withPackages (ps: [ps.kneed])' -I nixpkgs=. --run 'python3 -c "import kneed; print(kneed.__version__)"'
0.8.3
$ nix-shell -p 'python311.withPackages (ps: [ps.kneed])' -I nixpkgs=. --run 'python3 -c "import kneed; print(kneed.__version__)"'
0.8.3
```

So I guess the actual issue is with nixpkgs-review shell
