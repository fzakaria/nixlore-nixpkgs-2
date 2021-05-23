From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bisect-rustc: init at 0.6.0
Date: Sun, 23 May 2021 15:08:08 +0000
Message-ID: <122561.rc637560135@nixpkgs.nixlore.dev>
In-Reply-To: <122561.rc633975139@nixpkgs.nixlore.dev>
References: <122561@nixpkgs.nixlore.dev> <122561.rc633975139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122561#discussion_r637560135
X-GitHub-Login: lukegb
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

I think in the longer term it would be nice to automatically GC root these, but I don't think this is too much of a problem for this particular usecase (similarly for rustup, I guess).
