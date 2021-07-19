From: "ghedamat" <ghedamat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elixir iex segfaults on Apple m1
Date: Mon, 19 Jul 2021 21:09:58 +0000
Message-ID: <130665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130665
X-GitHub-Login: ghedamat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

on apple m1 chip iex (the Elixir console) segfaults on boot (latest unstable)

**To Reproduce**
Steps to reproduce the behavior:
1. nix-shell -p elixir
2. iex


**Expected behavior**
should not segfault

**Additional context**
seems related to an issue that exists also on homebrew
https://elixirforum.com/t/segmentation-fault-after-update-elixir-and-erlang/39871/9


**Notify maintainers**
@ryantm  (sorry if I got it wrong and should tag somone else)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/3in5xm6whasaic8pd5s9qhgsw8dhkp94-nix-info
  /nix/store/cp8012xdwn2n3niq4hvh9m4ifhqhni4k-DarwinTools-1
copying path '/nix/store/cp8012xdwn2n3niq4hvh9m4ifhqhni4k-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/3in5xm6whasaic8pd5s9qhgsw8dhkp94-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.5.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.14`
 - channels(james): `"nixos-21.11pre302265.c6c4a3d45ab, nixpkgs-21.11pre302265.c6c4a3d45ab"`
 - nixpkgs: `/Users/james/.nix-defexpr/channels/nixpkgs`
```

^^ note the channel information there is wrong because we use `niv` in our nix-shell so we are running unstable at the following sha
https://github.com/NixOS/nixpkgs/archive/bfef28861df7a97533e9b9b04ef66019edb390fb.tar.gz



Based on the linked elixir forum thread it seems like the machine is not reporting the right architecture but i'm not sure how to go about it

thanks for the help!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130665
