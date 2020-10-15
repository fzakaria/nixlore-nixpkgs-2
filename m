From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/containers: allow containers with long names to create private networks
Date: Thu, 15 Oct 2020 06:50:41 +0000
Message-ID: <100433.c708939770@nixpkgs.nixlore.dev>
In-Reply-To: <100433@nixpkgs.nixlore.dev>
References: <100433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100433#issuecomment-708939770
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch - in that case switching fails with:
```
machine # [    4.283293] container really-long-name[741]: Failed to set alternative interface name 've-really-long-name' to 've-really-l3QgY', ignoring: Operation not supported
machine # [    8.726324] container really-long-name[2492]: Cannot find device "ve-really-long-name"
```
The ethernet device itself _does_ get created - it's just that its alternative name remains unspecified, so it's only reachable via `ve-really-l3QgY`, instead of both `ve-really-l3QgY` and `ve-really-long-name`.

Maybe our container-startup-script (the one that crashes with `Cannot find device` above) could check kernel's version too and print more fine-grained error message telling user to reboot the machine?
