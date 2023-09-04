From: "shadowpsi" <shadowpsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU support broken in LXC/LXD
Date: Mon, 04 Sep 2023 06:11:34 +0000
Message-ID: <161431.c1704669190@nixpkgs.nixlore.dev>
In-Reply-To: <161431@nixpkgs.nixlore.dev>
References: <161431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161431#issuecomment-1704669190
X-GitHub-Login: shadowpsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I spent some time a while back trying to get this to work, and I have something which successfully gets `nvidia-smi` working inside of a ubuntu lxd container in NixOS:


Was wondering if you could assist. Been trying to get this to work but I get:
```
         at /nix/store/y7q5xxdjsili4gw5jnzrjxzj8pykqdx4-source/modules/lxd/default.nix:39:15:

           38|             oldAttrs: {
           39|               postPatch = ''
             |               ^
           40|                 ${oldAttrs.postPatch}

       error: attribute 'postPatch' missing

       at /nix/store/y7q5xxdjsili4gw5jnzrjxzj8pykqdx4-source/modules/lxd/default.nix:40:19:

           39|               postPatch = ''
           40|                 ${oldAttrs.postPatch}
             |                   ^
           41|                 substituteInPlace lxd/instance/drivers/driver_lxc.go \
```
