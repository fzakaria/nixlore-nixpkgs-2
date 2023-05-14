From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-mit: init at 5.12.146
Date: Sun, 14 May 2023 12:05:49 +0000
Message-ID: <231726.rc1193134718@nixpkgs.nixlore.dev>
In-Reply-To: <231726.patch.791dc667f29b@nixpkgs.nixlore.dev>
References: <231726@nixpkgs.nixlore.dev> <231726.patch.791dc667f29b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231726#discussion_r1193134718
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-mit/default.nix b/pkgs/applications/version-management/git-mit/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = [ openssl libgit2 libssh2 zlib ];
> +
> +  meta = {
> +    description = "Minimalist set of hooks to aid pairing and link commits to issues";
> +    homepage = "https://github.com/PurpleBooth/git-mit";
> +    license = lib.licenses.cc0;
> +    platforms = lib.platforms.all;

```suggestion
```

Rust does not run in all platforms. `rustPlatform.buildRustPackage` sets this automatically.
P.S.: if for any unknown reason it does not run in Darwin, add `broken = stdenv.isDarwin;` to `meta`.
