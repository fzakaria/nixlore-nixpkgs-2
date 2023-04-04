From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Tue, 04 Apr 2023 12:33:05 +0000
Message-ID: <222273.c1495894106@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#issuecomment-1495894106
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh my God, this is unbelievable 🤣:

```bash
❯ nix-shell torch-shell.nix --command "python torch-compile-tutorial-01.py"
ImportError: /nix/store/chzf3k3s07wd9i7xgzg6ha667bjhpc51-cudatoolkit-11.7.0/host-linux-x64/libstdc++.so.6: version `GLIBCXX_3.4.29' not found (required by /nix/store/q9vc4bbnpyswkl8scxaqgjlxpsh9ncb6-python3.10-torch-2.0.0/lib/python3.10/site-packages/torch/lib/libtorch_python.so)
```

Note that this libstdc++ comes from `cudatoolkit`. This must be a regression from https://github.com/NixOS/nixpkgs/pull/178440
