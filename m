From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Enable BTF
Date: Wed, 18 Aug 2021 08:48:59 +0000
Message-ID: <127922.c900937343@nixpkgs.nixlore.dev>
In-Reply-To: <127922@nixpkgs.nixlore.dev>
References: <127922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127922#issuecomment-900937343
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that shux. It works on my machine, and I tested kernel 5.10 and 5.12 (EDIT: 5.13 since latest staging removed 5.12). To test, I use a flake.nix system that looks like this:

```
{
    inputs.nixpkgs.url = "github:roblabla/nixpkgs/enable-btf";
    packages.x86_64-linux.kernel = nixpkgs.legacyPackages.x86_64-linux.linuxPackages_5_10.kernel;
    packages.x86_64-linux.configfile = nixpkgs.legacyPackages.x86_64-linux.linuxPackages_5_10.kernel.configfile;
  };
}
```

and then just run `nix build '.#configfile'`. The lockfile pins commit 34150f86c0a6b9d452bab09157896c3b85b103d1 now.

@Mic92 Could you provide the full logs so I can figure out what went wrong? Those warnings in the last 10 lines all seem "normal" to me, and not hard errors. The actual problem is probably burried in the logs.
