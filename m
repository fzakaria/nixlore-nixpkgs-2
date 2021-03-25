From: "tmward" <tmward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed build when installing Nix package manager from source
Date: Thu, 25 Mar 2021 20:22:49 +0000
Message-ID: <117389.c807418156@nixpkgs.nixlore.dev>
In-Reply-To: <117389@nixpkgs.nixlore.dev>
References: <117389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117389#issuecomment-807418156
X-GitHub-Login: tmward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl of course, feel free to use the changes!

So I tried both your options with no success. I then did the nuclear option and hard-coded the configuration flag in `pkgs/tools/package-management/nix/default.nix`. Maddeningly, none of the above worked. It still kept on doing the install tests which required having user namespaces.

As a work-around, I added `doInstallCheck = false;` to my nixpkgs/config.nix to override attributes which allowed it to install.

Unfortunately, after installation, I get this running any of the nix commands (after exporting NIX_PATH and sourcing nix.sh):

```
nix: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
```

Anything immediately obvious where I messed up?
