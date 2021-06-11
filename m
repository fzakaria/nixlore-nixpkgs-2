From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-rebuild now copies entire build closure when targeting remote hosts
Date: Fri, 11 Jun 2021 16:43:31 +0000
Message-ID: <126525.c859708634@nixpkgs.nixlore.dev>
In-Reply-To: <126525@nixpkgs.nixlore.dev>
References: <126525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126525#issuecomment-859708634
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the previous `nixos-rebuild .#nixosConfigurations.xxx --target-host remote.host` built the toplevel locally, then pushed it. Now this behavior pushes the .drv closure over, then realises it. Probably not that bad if the target host has a small configuration, but hosts which have 2-3 dozen services, and several dozen packages start to get .drv closures in the thousands, and it does become quite painful.

I guess I would have prefered `--build-host localhost` to be the default (which also would have retained previous behavior). And realisation on the target host should be done with `--build-host remote.host --target-host remote.host`
