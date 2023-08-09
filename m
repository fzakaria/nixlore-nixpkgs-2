From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable KUnit
Date: Wed, 09 Aug 2023 09:50:45 +0000
Message-ID: <247826.c1671015851@nixpkgs.nixlore.dev>
In-Reply-To: <247826@nixpkgs.nixlore.dev>
References: <247826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247826#issuecomment-1671015851
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yu-re-ka wrote to me as a member of the security team since she suspected that the option previously broke KASLR (thanks for your vigilance!), but it seems not to be the case based on this test:
```nix
with import ./. {};
nixosTest {
  name = "kaslr";
  nodes.machine = {
    # uncommenting this breaks the test, so I guess kaslr works
    #boot.kernelParams = ["nokaslr"];
  };
  testScript = ''
    start_all()
    a = machine.succeed("grep pvh_start_xen /proc/kallsyms").strip()
    machine.shutdown()
    start_all()
    b = machine.succeed("grep pvh_start_xen /proc/kallsyms").strip()
    assert a != b
  '';
}
```
