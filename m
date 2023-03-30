From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 30 Mar 2023 16:59:43 +0000
Message-ID: <223664.c1490631836@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1490631836
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll repeat once again that backendStdenv.cc.cc.lib is lethal dangerous now. I hope we come up with a better interface

Could we drop/override it somehow to prevent the footgun? Something like
```nix
backendStdenv = backendStdenv.override { cc.cc.lib = throw "deprecated! use X instead!"; }
```
