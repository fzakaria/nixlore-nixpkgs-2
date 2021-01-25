From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Mon, 25 Jan 2021 15:13:17 +0000
Message-ID: <109094.rc563799366@nixpkgs.nixlore.dev>
In-Reply-To: <109094.r575487711@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev> <109094.r575487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#discussion_r563799366
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/closure.rs b/pkgs/build-support/kernel/closure.rs
> @@ -0,0 +1,184 @@
> [...]
> +
> +fn main() {
> +    let args : Vec<OsString> = env::args_os().collect();
> +    let allow_missing = env::var_os("allowMissing").is_some();
> +    let firmware = env::var_os("firmware").unwrap();
> +    let data = ModulesData {
> +        kernel: Path::new(&args[1]).to_path_buf(),
> +        out_dir: Path::new(&args[2]).to_path_buf(),

why pass some through as env vars and some as argv, instead of using envvars for everything?
