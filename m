From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bisect-rustc: init at 0.6.0
Date: Tue, 18 May 2021 01:51:20 +0000
Message-ID: <122561.rc633975139@nixpkgs.nixlore.dev>
In-Reply-To: <122561.patch.f3379482072d@nixpkgs.nixlore.dev>
References: <122561@nixpkgs.nixlore.dev> <122561.patch.f3379482072d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122561#discussion_r633975139
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-bisect-rustc/0001-dynamically-patchelf-binaries.patch b/pkgs/development/tools/rust/cargo-bisect-rustc/0001-dynamically-patchelf-binaries.patch
> @@ -0,0 +1,56 @@
> [...]
> ++
> ++        eprintln!("info: you seem to be running NixOS. Attempting to patch {}",
> ++                  entry.path().to_str().unwrap());
> ++        let _ = ::std::process::Command::new("@patchelf@/bin/patchelf")
> ++            .arg("--set-rpath")
> ++            .arg("@libPath@")
> ++            .arg(entry.path())
> ++            .output();

one implication of this is that you could patch something, update your system, do a `nix-collect-garbage` and now you can't use the patched binaries anymore as nix doesn't know that you want to retain them.
