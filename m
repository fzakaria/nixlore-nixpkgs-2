From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Fri, 29 Jan 2021 17:38:06 +0000
Message-ID: <109094.rc566984647@nixpkgs.nixlore.dev>
In-Reply-To: <109094.rc563954659@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev> <109094.rc563954659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#discussion_r566984647
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/closure.rs b/pkgs/build-support/kernel/closure.rs
> @@ -0,0 +1,184 @@
> [...]
> +    fn mod_dep(&self, module : &OsString)
> +        -> HashSet<OsString> {
> +
> +        let dep_list = self.modinfo(module,"depends").unwrap();
> +        dep_list
> +            .split(|c| *c == b',')
> +            .map(|bs|
> +                 OsString::from_vec(

using to_string_lossy everywhere now, which should work for ascii
