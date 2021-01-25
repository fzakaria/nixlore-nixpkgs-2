From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Mon, 25 Jan 2021 15:20:40 +0000
Message-ID: <109094.rc563805573@nixpkgs.nixlore.dev>
In-Reply-To: <109094.r575487711@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev> <109094.r575487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#discussion_r563805573
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/closure.rs b/pkgs/build-support/kernel/closure.rs
> @@ -0,0 +1,184 @@
> [...]
> +
> +    fn copy_firmware(&self, module : &OsString) {
> +        if let Some(out) = self.modinfo(&module,"firmware") {
> +            let firmware : Vec<OsString> = out
> +                .split(|c| *c == b'\n')
> +                .filter(|bs| !bs.starts_with(b"name:"))
> +                .map(|bs| OsString::from_vec(Vec::from(bs)) )
> +                .collect();

The output format of `modinfo` should be described a bit more, maybe even parsed directly into a small data structure in `self.modinfo`.
