From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graph-cli: fix runtime crash, 0.1.18 -> 0.1.19
Date: Sat, 02 Sep 2023 09:46:28 +0000
Message-ID: <218533.c1703784110@nixpkgs.nixlore.dev>
In-Reply-To: <218533@nixpkgs.nixlore.dev>
References: <218533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218533#issuecomment-1703784110
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kilianar I tried your method, it works but I still had to keep these 2 changes:
```nix
  nativeBuildInputs = [ qt5.wrapQtAppsHook ];

    (matplotlib.override { enableQt = true; })
```

So compared to my original PR, I added your 2 changes and removed this one:
```nix
  postInstall = "wrapQtApp $out/bin/graph";
```

I trust you that it is better :sweat_smile: 

I tested with:
```
$ nom-shell -I nixpkgs=./ -p graph-cli
[]$ graph ~/sandbox/test-graph-cli.csv
```
and it works :+1:
