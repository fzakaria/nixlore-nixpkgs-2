From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bisect-rustc: init at 0.6.0
Date: Tue, 18 May 2021 08:27:35 +0000
Message-ID: <122561.rc634159649@nixpkgs.nixlore.dev>
In-Reply-To: <122561.rc633975139@nixpkgs.nixlore.dev>
References: <122561@nixpkgs.nixlore.dev> <122561.rc633975139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122561#discussion_r634159649
X-GitHub-Login: davidtwco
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

That's correct, the same is true of nixpkgs' `rustup` package (and the `rustup-toolchain-install-master` package):

https://github.com/NixOS/nixpkgs/blob/5b1d8990bd02d643a08fb4f7f41e559ec42896c1/pkgs/development/tools/rust/rustup/default.nix#L33-L39

I don't think this is a problem though, `cargo-bisect-rustc` downloads lots of rustc toolchains to bisect bugs introduced in rustc, those toolchains are most often removed as the bisection progresses (or at the end, I forget exactly) - thus it is unlikely that we end up with broken toolchains from this package. Without this patch, `cargo-bisect-rustc` won't work on NixOS (without using `buildFHSUserEnv` at least), so having this package makes `cargo-bisect-rustc` practical to use on NixOS.
