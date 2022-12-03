From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python310Packages.cleo: 1.0.0a5 -> 2.0.1
Date: Sat, 03 Dec 2022 11:10:15 +0000
Message-ID: <203396.c1336136497@nixpkgs.nixlore.dev>
In-Reply-To: <203396@nixpkgs.nixlore.dev>
References: <203396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203396#issuecomment-1336136497
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I  did have to patch some packages i just use in a private project to use the core.mansory api, to make them usable with poetry-core.

```nix
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace 'build-backend = "poetry.masonry.api"' 'build-backend = "poetry.core.masonry.api"'
  '';
```

Just in case someone else comes around here.
