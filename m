From: "Fryuni" <Fryuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SFTP deployment is boken in JetBrains IDEs on unstable (since 2022.2 versions)
Date: Thu, 01 Sep 2022 16:37:18 +0000
Message-ID: <189298.c1234522199@nixpkgs.nixlore.dev>
In-Reply-To: <189298@nixpkgs.nixlore.dev>
References: <189298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189298#issuecomment-1234522199
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some other issues introduced on those new versions, those are actual issues on the new version and not on the packing for Nixpkgs. It seems like there were quite a few related to SSH (remote debugger, SFTP, remote interpreter, etc.)

Some of them were fixes on patch releases, we need another update.
It would be great to have a parameter allowing overwriting the version. Something like:
```nix
pkgs.jetbrains.<product>.withVersion {
  version = "2022.2.2";
  sha256 = "...";
}
```
