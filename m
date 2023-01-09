From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Glaxnimate: init at 0.5.1
Date: Mon, 09 Jan 2023 14:38:08 +0000
Message-ID: <209669.c1375720647@nixpkgs.nixlore.dev>
In-Reply-To: <209669@nixpkgs.nixlore.dev>
References: <209669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209669#issuecomment-1375720647
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion @tobiasBora
xvbf is not supported on darwin. So running `nix-build -A glaxnimate.passthru.tests.version` will always fail on darwin with:
```console
Package ‘xvfb-run’ in /Users/tricktron/github/my-forks/nixpkgs/pkgs/tools/misc/xvfb-run/default.nix:59 is not supported on ‘aarch64-darwin’, refusing to evaluate.
```

I don't know any replacement for xvfb-run on darwin and since the testers.testVersion function is mostly intended for binaries without any GUI I think it is best to just disable the passthru test on darwin.

Maybe something like: 
```nix
passthru.tests.version = lib.optionalAttrs stdenv.isLinux (testers.testVersion {
    package = glaxnimate;
    command = "${xvfb-run}/bin/xvfb-run glaxnimate --version";
  });
```

Edit: I could open a pr if you like.
