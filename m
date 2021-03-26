From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amdgpu: remove
Date: Fri, 26 Mar 2021 09:02:29 +0000
Message-ID: <117519.c808053507@nixpkgs.nixlore.dev>
In-Reply-To: <117519@nixpkgs.nixlore.dev>
References: <117519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117519#issuecomment-808053507
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about tweaking the condition instead?
```nix
config.services.xserver.videoDrivers == [ "amdgpu" ]
```
or perhaps
```nix
!elem "radeon" config.services.xserver.videoDrivers
```

That's assuming there are devices that can be handled by both kernel drivers and radeon may get preferred.
