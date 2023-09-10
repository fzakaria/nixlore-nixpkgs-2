From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.nixpkgs-check-by-name: Fix for symlinked tempdirs
Date: Sun, 10 Sep 2023 17:00:44 +0000
Message-ID: <254435.rc1320822308@nixpkgs.nixlore.dev>
In-Reply-To: <254435.patch.d518eb94eee9@nixpkgs.nixlore.dev>
References: <254435@nixpkgs.nixlore.dev> <254435.patch.d518eb94eee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254435#discussion_r1320822308
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -59,7 +59,7 @@ pub fn check_values<W: io::Write>(
>          .args(["--arg", "attrsPath"])
>          .arg(attrs_file.path())

This one needs to be canonicalised aswell.

```suggestion
        .arg(attrs_file.path().canonicalize()?)
```

Once you do that, it appears to work on Darwin.

Perhaps it'd be better to just do that up top in the `attrs_file` declaration though?
