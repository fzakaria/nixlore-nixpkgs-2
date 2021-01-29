From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Fri, 29 Jan 2021 17:34:14 +0000
Message-ID: <109094.rc566982392@nixpkgs.nixlore.dev>
In-Reply-To: <109094.rc563793542@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev> <109094.rc563793542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#discussion_r566982392
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/closure.rs b/pkgs/build-support/kernel/closure.rs
> @@ -0,0 +1,184 @@
> [...]
> +            .collect()
> +    }
> +
> +}
> +
> +
> +fn eprint_os<S : AsRef<OsStr>>(s : S) {
> +    std::io::stderr().write_all(s.as_ref().as_bytes()).unwrap();

The explicit as_ref was needed because S would otherwise require an OsStringExt constraint, but this function is gone now anyway
