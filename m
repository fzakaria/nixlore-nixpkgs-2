From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manix: init at 0.6.2
Date: Tue, 15 Sep 2020 20:21:53 +0000
Message-ID: <98058.rc488950023@nixpkgs.nixlore.dev>
In-Reply-To: <98058.patch.92ba610833f1@nixpkgs.nixlore.dev>
References: <98058@nixpkgs.nixlore.dev> <98058.patch.92ba610833f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98058#discussion_r488950023
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/manix/default.nix b/pkgs/tools/nix/manix/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  buildInputs = stdenv.lib.optional stdenv.isDarwin [ darwin.Security ];
> +
> +  cargoSha256 = "0f2q3bj1cmpbma0fjhc2lc92j4al78fhrx3yc37kmbgzaza0yan5";
> +
> +  meta = with stdenv.lib; {
> +    description = "A Fast Documentation Searcher for Nix";
> +    homepage    = "https://github.com/mlvzk/manix";

```diff
-    homepage    = "https://github.com/mlvzk/manix";
+    homepage    = src.meta.homepage;
```
