From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Fix cross compilation of derivations defined in NixOS via pkgs
Date: Fri, 09 Sep 2022 13:55:57 +0000
Message-ID: <190358.c1242007200@nixpkgs.nixlore.dev>
In-Reply-To: <190358@nixpkgs.nixlore.dev>
References: <190358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190358#issuecomment-1242007200
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this PR, you have to write it like:
```nix
pkgs.runCommand "validate-vector-conf" { nativeBuildInputs = [ pkgs.vector ]; } ''
  vector validate --no-environment "${file}"
  ln -s "${file}" "$out"
''
```

You do not need to add `buildPackages`, but you have to put `vector` into `nativeBuildInputs`.
