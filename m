From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Glaxnimate: init at 0.5.1
Date: Sun, 08 Jan 2023 16:16:48 +0000
Message-ID: <209669.c1374872579@nixpkgs.nixlore.dev>
In-Reply-To: <209669@nixpkgs.nixlore.dev>
References: <209669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209669#issuecomment-1374872579
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some simple ideas for an integration test in `nixos/tests`:
> 
> * Check the output of `${glaxnimate}/bin/glaxnimate --version`

I tried to add this test with:

```nix
passthru.tests.version = testers.testVersion {
    package = glaxnimate;
    command = "glaxnimate --version";
  };
```

However, on aarch64-darwin running this with `nix-build -A glaxnimate.passthru.tests.version` fails with `glaxnimate --version returned a non-zero exit code.`

On the other hand, building glaxnimate and the running manually `result/bin/glaxnimate --version` works.

Edit: And `echo $?` afterwards returns 0 as expected.

Any ideas?
