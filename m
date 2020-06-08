From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: add settings option to supersede configFile
Date: Mon, 08 Jun 2020 03:06:40 +0000
Message-ID: <89781.c640336656@nixpkgs.nixlore.dev>
In-Reply-To: <89781@nixpkgs.nixlore.dev>
References: <89781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89781#issuecomment-640336656
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Config looks sane to me with go-toml's output:
```
[matt@servnerr-3:~/src/nixpkgs]$ cat /nix/store/zybrs1y0pmwys3djwkbcaskpaclzqv7b-corerad.toml

[debug]
  address = "localhost:9430"
  prometheus = true

[[interfaces]]
  monitor = true
  name = "eth0"

[[interfaces]]
  advertise = true
  name = "eth1"

  [[interfaces.prefix]]
    prefix = "::/64"

```

I did just notice that https://github.com/NixOS/nixpkgs/pull/89744 uses the tool `yj` for this. Is there a defacto config conversion tool in the tree? I'm happy to change if necessary.
