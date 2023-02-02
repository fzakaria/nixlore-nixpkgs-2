From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.9.18 -> 2.9.19
Date: Thu, 02 Feb 2023 22:43:31 +0000
Message-ID: <213508.c1414473359@nixpkgs.nixlore.dev>
In-Reply-To: <213508@nixpkgs.nixlore.dev>
References: <213508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213508#issuecomment-1414473359
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: I had some malconfiguration with python packages, hanging over from the `urllib` debacle (not supporting aarch64-darwin) — none of what follows is an actual issue with nixpkgs.

I'm seeing the following breakage in the awscli2 build (on darwin).

```console
  Found duplicated packages in closure for dependency 'jsonschema':
    jsonschema 4.17.3 (/nix/store/f7i3wgiqz1w676brqrnf0xsajxdfx632-python3.10-jsonschema-4.17.3/lib/python3.10/site-packages)
    jsonschema 4.17.3 (/nix/store/8821r67hrk8qdbibfhfhv7q1323fnhzx-python3.10-jsonschema-4.17.3/lib/python3.10/site-packages)
  Found duplicated packages in closure for dependency 'pyrsistent':
    pyrsistent 0.19.3 (/nix/store/mm6j1sgq6zmp3czrifvxwiw6lshqj79p-python3.10-pyrsistent-0.19.3/lib/python3.10/site-packages)
    pyrsistent 0.19.3 (/nix/store/2f6j76x6hmi3nyxhg5rbxp1ifll0dryx-python3.10-pyrsistent-0.19.3/lib/python3.10/site-packages)
```

The issue has been introduced in the last two weeks or so. It might be a subsequent commit that has caused the problem (the failing build is e1e1b192c1a5aab2960bf0a0bd53a2e8124fa18e).

Edit: Ah, the previous `nixos-unstable` version 2caf4ef5005ecc68141ecb4aac271079f7371c44 _does_ build, so the issue occurred after this merge.
