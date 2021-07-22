From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Thu, 22 Jul 2021 23:46:15 +0000
Message-ID: <103560.c885306796@nixpkgs.nixlore.dev>
In-Reply-To: <103560@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#issuecomment-885306796
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `deps.nix` approach is almost working, I just can't quite figure out how to launch the kernel. Something like this:

```nix
{ pkgs, jre, writeShellScript }:

let cljdeps = import ./deps.nix { inherit pkgs; };
    classp  = cljdeps.makeClasspaths {};

in

writeShellScript "clojupyter" ''
  ${jre}/bin/java -cp ${classp} clojupyter.kernel.core $*
''
```
