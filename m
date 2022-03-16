From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet-sdk messes up the $HOME variable
Date: Wed, 16 Mar 2022 15:36:23 +0000
Message-ID: <164450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164450
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## How to reproduce?

Run `nix-shell -p htop` and observe:

```
$ echo $HOME
/home/foo
```

Run `nix-shell -p dotnet-sdk` and observe:

```
$ echo $HOME
/tmp/tmp.c6ZOMDffpj
```

I assume this is caused by: https://github.com/NixOS/nixpkgs/blob/b13005f62433e5689c0d7b51606f2edacb035578/pkgs/development/compilers/dotnet/build-dotnet.nix#L93

// cc @IvarWithoutBones

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164450
