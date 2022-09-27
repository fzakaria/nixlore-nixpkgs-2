From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-ml-py: init 11.515.48
Date: Tue, 27 Sep 2022 16:42:14 +0000
Message-ID: <189028.c1259774181@nixpkgs.nixlore.dev>
In-Reply-To: <189028@nixpkgs.nixlore.dev>
References: <189028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189028#issuecomment-1259774181
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we can preserve `LD_LIBRARY_PATH` behaviour if we try paths in this order:

```nix
''
try:
    nvmlLib = CDLL("libnvidia-ml.so.1")
except OSError:
    nvmlLib = CDLL("${addOpenGLRunpath.driverLink}")
''
```

Idk if it affects nixGL in any way
