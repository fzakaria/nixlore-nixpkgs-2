From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waynergy: init at 0.0.13
Date: Tue, 18 Oct 2022 11:34:41 +0000
Message-ID: <196478.r1145618047@nixpkgs.nixlore.dev>
In-Reply-To: <196478@nixpkgs.nixlore.dev>
References: <196478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196478#pullrequestreview-1145618047
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Bachp is right:
```console
[nix-shell:~/.cache/nixpkgs-review/pr-196478/results/waynergy]$ find . -type f | xargs grep -a '/usr'
./share/applications/waynergy.desktop:Exec=/usr/bin/waynerg
```

`substituteInPlace` is generally the solution, in either `postPatch` (when source is available prebuild) or `postInstall`.
