From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeltachat: init at 1.54.0
Date: Fri, 30 Apr 2021 10:59:38 +0000
Message-ID: <121151.rc623792793@nixpkgs.nixlore.dev>
In-Reply-To: <121151.patch.5d8f586b3321@nixpkgs.nixlore.dev>
References: <121151@nixpkgs.nixlore.dev> <121151.patch.5d8f586b3321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121151#discussion_r623792793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ]);
> +
> +  meta = with lib; {
> +    description = "Delta Chat Rust Core library";
> +    homepage = "https://github.com/deltachat/deltachat-core-rust/";
> +    changelog = "https://github.com/deltachat/deltachat-core-rust/blob/${version}/CHANGELOG.md";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ dotlambda ];

```suggestion
    maintainers = with maintainers; [ dotlambda ];
    # darwin fails with:
    # error: failed to add native library /private/tmp/nix-build-libdeltachat-1.52.0.drv-0/source/target/release/build/libsqlite3-sys-e85b24d5407a705c/out/libsqlite3.a: file too small to be an archive
    broken = stdenv.isDarwin;
```

feel free to short the error message.
