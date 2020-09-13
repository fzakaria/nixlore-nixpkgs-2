From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fac-build: init at 0.5.3
Date: Sun, 13 Sep 2020 06:59:00 +0000
Message-ID: <97868.rc487491097@nixpkgs.nixlore.dev>
In-Reply-To: <97868.patch.16beff405dd7@nixpkgs.nixlore.dev>
References: <97868@nixpkgs.nixlore.dev> <97868.patch.16beff405dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97868#discussion_r487491097
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/fac/default.nix b/pkgs/development/tools/build-managers/fac/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  cargoSha256 = "sha256:1kk1d957h34z0z5xvzdrbjz99qddw20kpkrw7pn5nxnanyjavln5";
> +
> +  buildInputs = with pkgs; [ git ];
> +
> +  # fac calls git at runtime, expecting it to be in the PATH,
> +  # so we need to patch it to call git by absolute path instead.
> +  postPatch = ''
> +    sed -i "/std::process::Command::new/ s:git:${pkgs.git}/bin/git:" src/git.rs

```suggestion
    substituteInPlace src/git.rs
      --replace 'std::process::Command::new("git")' 'std::process::Command::new("${git}/bin/git")'
```

Untested, may need some quoting fixes. But `substituteInPlace` is preferred, unless you really need regexps. It has some benefits, including warning when no substitutions were made.
