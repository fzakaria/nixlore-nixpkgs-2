From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: "error: opening directory '/nix/store/.../: Too many open files"
Date: Wed, 02 Aug 2023 14:13:45 +0000
Message-ID: <220990.c1662290416@nixpkgs.nixlore.dev>
In-Reply-To: <220990@nixpkgs.nixlore.dev>
References: <220990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220990#issuecomment-1662290416
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people hitting this with krops: Use `writeCommand` and modify how `nixos-rebuild` is called:

```nix
  host = pkgs.krops.writeCommand "deploy" {
    source = /* ... */;
    target = /* ... */;
    command = targetPath: ''
      ulimit -n 65535
      nixos-rebuild --max-jobs 1 -I ${targetPath} switch
    '';
  };
```

That seems to fix the issue for me.
