From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Tue, 19 Apr 2022 19:35:41 +0000
Message-ID: <165484.c1103021663@nixpkgs.nixlore.dev>
In-Reply-To: <165484@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#issuecomment-1103021663
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 165484` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.devito
- python39Packages.devito

  6 packages built:

- python310Packages.codepy
- python310Packages.contexttimer
- python310Packages.pyrevolve
- python39Packages.codepy
- python39Packages.contexttimer
- python39Packages.pyrevolve

Probably due to an update of sympy?
```
       > 
       For full logs, run 'nix log /nix/store/rl2lkcdy6wg7zgkjh2nyyazqf7m17l8m-python3.10-devito-4.6.2.drv'.
error: builder for '/nix/store/6cjjnzzacjjl7bznr5sh18yglxi6dim5-python3.9-devito-4.6.2.drv' failed with exit code 1;
       last 10 log lines:
       > Requirement already satisfied: anytree<=2.8,>=2.4.3 in /nix/store/fz4cqnk5ik03ky8dmxc5wfmdqk5c24r8-python3.9-anytree-2.8.0/lib/python3.9/site-packages (from devito==4.6.2) (2.8.0)
       > Requirement already satisfied: cgen>=2020.1 in /nix/store/f2x8f5d58a2gsd5jh6gndnny6cb2n13j-python3.9-cgen-2020.1/lib/python3.9/site-packages (from devito==4.6.2) (2020.1)
       > Requirement already satisfied: scipy in /nix/store/w3g9bi4i5vgx99xggf7w7sz06cwpzfdd-python3.9-scipy-1.8.0/lib/python3.9/site-packages (from devito==4.6.2) (1.8.0)
       > Requirement already satisfied: click<9.0 in /nix/store/jx97i20a84abbr6hsalwxvcr9m00sphh-python3.9-click-8.1.2/lib/python3.9/site-packages (from devito==4.6.2) (8.1.2)
       > Requirement already satisfied: pip>=9.0.1 in /nix/store/sp288mm6y6i8nakr5drk725981cmlggm-python3.9-pip-22.0.4/lib/python3.9/site-packages (from devito==4.6.2) (22.0.4)
       > Requirement already satisfied: cached-property in /nix/store/3gqmd8zcrfd1jb679whrwcgp4kfsv6wa-python3.9-cached-property-1.5.2/lib/python3.9/site-packages (from devito==4.6.2) (1.5.2)
       > Requirement already satisfied: py-cpuinfo<=8 in /nix/store/8wh5s40nfrvhvaajbp3h9vdxx3s8p1bv-python3.9-py-cpuinfo-8.0.0/lib/python3.9/site-packages (from devito==4.6.2) (8.0.0)
       > ERROR: Could not find a version that satisfies the requirement sympy<=1.9,>=1.7 (from devito) (from versions: none)
       > ERROR: No matching distribution found for sympy<=1.9,>=1.7
       > 
```
You may need to patch the requirements.txt to have more relaxed requirements. Sympy is currently at version 1.10.1 in nixpkgs.
