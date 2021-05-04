From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: Normalize the fetched files to make hashes more stable?
Date: Tue, 04 May 2021 06:18:40 +0000
Message-ID: <121259.c831707946@nixpkgs.nixlore.dev>
In-Reply-To: <121259@nixpkgs.nixlore.dev>
References: <121259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121259#issuecomment-831707946
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is already some kind of normalisation https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/cargo-vendor-normalise.py

Indeed. I think the primary question is how we want to normalize permissions. Upstream cargo vendoring has the correct behavior again (retain the permissions set by upstream). But things could break again if another permission-modifying bug is introduced. So, that speaks in favor of normalizing permissions.

We cannot set all files to 0644 and directories to 0755, since some crates contain other material (e.g. scripts that are run by `build.rs`).

An idea: set all directory permissions to `0755` and `*.{rs,toml}` to `0644`. For all other files, set permissions to `0755` if the file has the executable bit set for users or `0644` otherwise. Let's hope that Rust crates do not have files with the SUID bit set :fearful: .
