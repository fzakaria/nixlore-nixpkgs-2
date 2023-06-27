From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trying to make use of `lib.systems.architectures.features`
Date: Tue, 27 Jun 2023 04:44:07 +0000
Message-ID: <240045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240045
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked into [`lib/systems/architectures.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/systems/architectures.nix) and found that the predicates at the bottom of the file are used [here](https://github.com/NixOS/nixpkgs/blob/548c591cb971db62395589e1ff88af25068096c2/lib/systems/default.nix#L234).

I have a Ryzen 7 4750u and desire to enable all the available features that GCC can use and/or compile with.
When `import nixpkgs`, I tried setting `localSystem` to:
```
{
  system = "x86_64-linux";
  gcc.arch = "znver2";
}
```

This results in the following error:
```
error: a 'x86_64-linux' with features {gccarch-znver2} is required to build '/nix/store/zy4h2yj3ssv8q582lzl613w64zgi5z3m-bootstrap-stage0-glibc-bootstrapFiles.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```

What is the intended usage of these platform feature flags? I could set them individually, but when there's already machinery in place to handle this, well...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240045
