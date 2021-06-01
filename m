From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: importCargoLock may accept lockText instead of lockFile as a param
Date: Tue, 01 Jun 2021 03:33:48 +0000
Message-ID: <124961.c851779687@nixpkgs.nixlore.dev>
In-Reply-To: <124961@nixpkgs.nixlore.dev>
References: <124961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124961#issuecomment-851779687
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk I tested myself and found that cargo will check wether `Cargo.lock` matches the vendor dir itself. Then what's the point of symlinking `Cargo.lock` into the vendor dir and checking it in `cargoSetupPostPatchHook`?
Edit: git deps are not checked (nor locked by hash), that might be a problem and should be a cargo issue.

ref: [cargoSetupPostPatchHook](https://github.com/danieldk/nixpkgs/blob/d3769e43c34fe16a263938c584e6cdc92b18f6d5/pkgs/build-support/rust/hooks/cargo-setup-hook.sh#L45)
