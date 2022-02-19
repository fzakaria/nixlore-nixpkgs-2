From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: split in multiple systemd services and harden them
Date: Sat, 19 Feb 2022 19:36:23 +0000
Message-ID: <98455.c1046089745@nixpkgs.nixlore.dev>
In-Reply-To: <98455@nixpkgs.nixlore.dev>
References: <98455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98455#issuecomment-1046089745
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phryneas yes, this PR chrooted `syncoid` in a temporary `RootDirectory=`, hence if you do not put your ssh key in one of the following directories (or one of their sub-directories): `[ builtins.storeDir "/etc" "/run" ];` the key will not be accessible to `syncoid`. If you need to use a custom directory, you can add it to `config.services.syncoid.service.serviceConfig.BindReadOnlyPaths`.

Note that https://github.com/NixOS/nixpkgs/pull/147559 (awaiting reviews) uses the new systemd option `LoadCredential=` which takes care to mount the key in the `RootDirectory=`.
