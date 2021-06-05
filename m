From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: symlink components needed for compilation to default places
Date: Sat, 05 Jun 2021 21:35:01 +0000
Message-ID: <125830.c855298837@nixpkgs.nixlore.dev>
In-Reply-To: <125830@nixpkgs.nixlore.dev>
References: <125830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125830#issuecomment-855298837
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The **[following sample](https://gist.github.com/thoughtpolice/1eb103f6b9f9f64fba9afe44c7716766)** works as intended, and is based on the **[official SystemVerilog example](https://github.com/verilator/example-systemverilog)** for Verilator. I don't see anything out of place here; logs from a successful build are as follows:

```
$ git -C /etc/nixos/nixpkgs rev-parse HEAD
8dbcb67680e5bda68d394c89321faa91eefb9227

$ git clone https://gist.github.com/thoughtpolice/1eb103f6b9f9f64fba9afe44c7716766 verilator-test && cd verilator-test
$ nix-shell -p verilator
[nix-shell:~/tmp/verilator-test]$ verilator --version
Verilator 4.202 2021-04-24 rev v4.200-110-g15f7741ea

[nix-shell:~/tmp/verilator-test]$ make
...
[nix-shell:~/tmp/verilator-test]$ ./sim.exe
ok done
- top.v:13: Verilog $finish
```

Can you provide a minimal working test case that illustrates what problem you're having? Thanks!
