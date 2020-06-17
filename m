From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbconvert: add missing dependency
Date: Wed, 17 Jun 2020 14:30:54 +0000
Message-ID: <90629.c645410526@nixpkgs.nixlore.dev>
In-Reply-To: <90629@nixpkgs.nixlore.dev>
References: <90629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90629#issuecomment-645410526
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What nixpkgs version are you using?

I'm seeing this on current master, 98cac43 (building on Darwin).

Here's a reproduction:
```
$ git rev-parse HEAD                                                                                                            
98cac435f30251c0c8014440376759b67b3703ba

$ nix-env -f . --no-build-output -iA pkgs.python3Packages.nbconvert                                                                   
installing 'python3.8-nbconvert-5.6.1'
these derivations will be built:
  /nix/store/2r9hy273494bvzzx7dknalms18kx8bmc-python3.8-nbconvert-5.6.1.drv
building '/nix/store/2r9hy273494bvzzx7dknalms18kx8bmc-python3.8-nbconvert-5.6.1.drv'...
builder for '/nix/store/2r9hy273494bvzzx7dknalms18kx8bmc-python3.8-nbconvert-5.6.1.drv' failed with exit code 1; last 10 log lines:
  Requirement already satisfied: bleach in /nix/store/nmnh2x9l3554i4bnvrc4snlavkkr7dxn-python3.8-bleach-3.1.5/lib/python3.8/site-packages (from nbconvert==5.6.1) (3.1.5)
  Requirement already satisfied: jinja2>=2.4 in /nix/store/k8rpybz8lwsh459fn2nxxv4j66cz8afl-python3.8-Jinja2-2.11.2/lib/python3.8/site-packages (from nbconvert==5.6.1) (2.11.2)
  Requirement already satisfied: mistune<2,>=0.8.1 in /nix/store/c748c2grgqicyrbq7pzdgypwy0ng9v2p-python3.8-mistune-0.8.4/lib/python3.8/site-packages (from nbconvert==5.6.1) (0.8.4)
  Requirement already satisfied: jupyter-core in /nix/store/46h72x5wm15qyzj6nnmycm8rb7b232x6-python3.8-jupyter_core-4.6.3/lib/python3.8/site-packages (from nbconvert==5.6.1) (4.6.3)
  Requirement already satisfied: nbformat>=4.4 in /nix/store/k6ndshbinc8ip47vn31krhmiwrbsivzq-python3.8-nbformat-5.0.6/lib/python3.8/site-packages (from nbconvert==5.6.1) (5.0.6)
  Requirement already satisfied: traitlets>=4.2 in /nix/store/wn71v632by345hgsy056273i33ki4yqc-python3.8-traitlets-4.3.3/lib/python3.8/site-packages (from nbconvert==5.6.1) (4.3.3)
  Requirement already satisfied: entrypoints>=0.2.2 in /nix/store/xkv0swvy01apjsiwdl7rax8k2kdlx8fs-python3.8-entrypoints-0.3/lib/python3.8/site-packages (from nbconvert==5.6.1) (0.3)
  Requirement already satisfied: defusedxml in /nix/store/079mnjz1w3p83r83hl7sn6r43iyscv82-python3.8-defusedxml-0.6.0/lib/python3.8/site-packages (from nbconvert==5.6.1) (0.6.0)
  ERROR: Could not find a version that satisfies the requirement packaging (from bleach->nbconvert==5.6.1) (from versions: none)
  ERROR: No matching distribution found for packaging (from bleach->nbconvert==5.6.1)
error: build of '/nix/store/2r9hy273494bvzzx7dknalms18kx8bmc-python3.8-nbconvert-5.6.1.drv' failed
```
###### `nix-info` output

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.4.0, macOS 10.15.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(matt): `"darwin, home-manager"`
 - channels(root): `"nixpkgs-20.09pre229671.9d0c3ffe678, darwin, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
