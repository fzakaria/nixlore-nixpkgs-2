From: "xvuko" <xvuko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `crrcsim` doesn't start
Date: Thu, 19 Nov 2020 14:30:40 +0000
Message-ID: <104066.c730412709@nixpkgs.nixlore.dev>
In-Reply-To: <104066@nixpkgs.nixlore.dev>
References: <104066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104066#issuecomment-730412709
X-GitHub-Login: xvuko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crrcsim is saving full path in user configuration file:
```
<location name="/nix/store/krj2agnnwsrzryf4k261ff2b7mxp1p3a-crrcsim-0.9.13/share/crrcsim/scenery/davis-orig.xml" />
```
Steps to reproduce:
1. open crrcsim
2. change location to other than default
3. save settings
4. close crrcsim
5. run nix-store --delete on crcsim store path
6. run crrcsim binary from different build (store path)

This can be "fixed" by deleting / modifying config in: $home/.crrcsim/crrcsim.xml

Handling of missing files needs to be fixed in upstream.
