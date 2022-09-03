From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 02:45:26 +0000
Message-ID: <189539.rc962090709@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962090709
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
> @@ -0,0 +1,178 @@
> [...]
> +fn main() -> anyhow::Result<()> {
> +    let mut args = env::args().skip(1);
> +
> +    let lock: PackageLock = serde_json::from_str(&fs::read_to_string(args.next().unwrap())?)?;
> +
> +    let out = PathBuf::from(args.next().unwrap()).join("_cacache");
> +
> +    let print_hash = args.next().is_some();

Adding a help message would be good, considering this will be used by update scripts.
