From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: test all versions
Date: Sat, 11 Feb 2023 11:59:17 +0000
Message-ID: <215482.c1426716444@nixpkgs.nixlore.dev>
In-Reply-To: <215482@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482#issuecomment-1426716444
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is necessary to enable tests per K3s version. Something like this:

File example: pkgs/applications/networking/cluster/k3s/1_25/default.nix
Line: ~325
```
  passthru.tests =
    let k3s_version = "k3s_" + lib.replaceStrings ["."] ["_"] (lib.versions.majorMinor k3sVersion); in
    {
      single-node = nixosTests.k3s.single-node.${k3s_version};
      multi-node = nixosTests.k3s.multi-node.${k3s_version};
    };
```

Then, tests can be run as:
`nix build .#k3s_1_25.passthru.tests.single-node`
