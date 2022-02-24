From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Thu, 24 Feb 2022 11:55:07 +0000
Message-ID: <158613.c1049784025@nixpkgs.nixlore.dev>
In-Reply-To: <158613@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#issuecomment-1049784025
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the logs, it looks like autoPatchelfHook isn't running at all on darwin.

https://github.com/ConnorBaker/nixpkgs/blob/799d7434e2a49407b6506cecb21d3f1fd3d3ae4c/pkgs/applications/networking/cluster/hadoop/default.nix#L38

```
optional (stdenv.isLinux && (nativeLibs != [ ] || libPatches != "")) [ autoPatchelfHook ];
```

You'll just have to drop the stdenv.isLinux here.
