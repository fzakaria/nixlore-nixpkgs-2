From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-container: fix `nixpkgs` container options being ignored
Date: Mon, 14 Dec 2020 17:27:46 +0000
Message-ID: <106767.c744591630@nixpkgs.nixlore.dev>
In-Reply-To: <106767@nixpkgs.nixlore.dev>
References: <106767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106767#issuecomment-744591630
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the test and added a helpful error message for current users of `pkgs` to avoid unexplained breaking changes.

To test the error message, run
```bash
nix-instantiate --eval - <<'EOF'
(import /path/to/nixpkgs/nixos {
  configuration = { pkgs, ... }: {
    containers.test = {
      inherit pkgs;
      config = {};
    };
  };
}).vm.outPath
EOF
```
