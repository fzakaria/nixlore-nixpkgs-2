From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/opendkim: systemd sandbox
Date: Thu, 13 Aug 2020 09:31:07 +0000
Message-ID: <93314.c673371751@nixpkgs.nixlore.dev>
In-Reply-To: <93314@nixpkgs.nixlore.dev>
References: <93314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93314#issuecomment-673371751
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tnias I think we need to add a `ReadWritePaths = [cfg.keyPath]`. The current implementation is working because the default value of `keyPath` is `/var/lib/opendkim/keys` which is in the default systemd `stateDir`. But if we set `keyPath` to something else, the `preStart` script could then not write the key.
@symphorien If `cfg.keyPath` is a "readWrite" path, I think this should work for SNM.
