From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: mark broken on x86_64-darwin
Date: Tue, 11 Apr 2023 16:28:43 +0000
Message-ID: <225308.c1503725999@nixpkgs.nixlore.dev>
In-Reply-To: <225308@nixpkgs.nixlore.dev>
References: <225308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225308#issuecomment-1503725999
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is not really broken, you can check that with Xcode Command Line Tools installed:

```bash
$ nix-build -A OVMF --argstr system x86_64-darwin
/nix/store/2r0mmh0adkh63z36751qd1jzvr338lgh-OVMF-202211
```

Maybe something like `preferLocalBuild = stdenv.isDarwin && stdenv.isx86_64` or `meta.hydraPlatforms = lib.platforms.linux` instead?
