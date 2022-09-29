From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-ml-py: init 11.515.48
Date: Thu, 29 Sep 2022 14:29:31 +0000
Message-ID: <189028.c1262367560@nixpkgs.nixlore.dev>
In-Reply-To: <189028@nixpkgs.nixlore.dev>
References: <189028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189028#issuecomment-1262367560
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
buildPythonPackage {
    # ...
    patches = [
        ./0001-locate-libnvidia-ml.so.1-on-NixOS.patch
    ];
    # ...
}
```
or
```nix
buildPythonPackage {
    # ...
    patches = [
        (writeText "0001-locate-libnvidia-ml.so.1-on-NixOS.patch" ''
            ...
        '')
    ];
    # ...
}
```
