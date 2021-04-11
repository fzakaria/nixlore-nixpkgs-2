From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreddit: init at 0.10.1
Date: Sun, 11 Apr 2021 16:22:47 +0000
Message-ID: <113185.rc611212116@nixpkgs.nixlore.dev>
In-Reply-To: <113185.patch.ecae4bfe9de8@nixpkgs.nixlore.dev>
References: <113185@nixpkgs.nixlore.dev> <113185.patch.ecae4bfe9de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113185#discussion_r611212116
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/libreddit/default.nix b/pkgs/servers/libreddit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, rustPlatform
> +, fetchFromGitHub
> +, Security
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "libreddit";
> +  version = "0.3.0";

libreddit at version 0.3.0 is running, but cannot fetch Reddit: `https://www.reddit.com/r/popular/hot.json?&raw_json=1 - Couldn't send request to Reddit: Head byte length should be less than 8kb`. The solution is to update the package.
```suggestion
  version = "0.10.1";
```
This version does no longer provide a `Cargo.lock`, so a patch seems required.
```diff
-  cargoSha256 = "0gk92bpqp462yrmnlkff311i6rgww4a9pan4xr435q2clajq79lw";
+  cargoSha256 = "0jx9sgdvp1x3hjrk1mqp52rfakmfgs5fgxz1hz4a3jj4nyrlx6k7";
+
+  cargoPatches = [
+    # a patch file to add/update Cargo.lock in the source code
+    ./add-Cargo.lock.patch
+  ];
```
With `add-Cargo.lock.patch` being <https://gist.github.com/erdnaxe/c4e25376e78f7996391d7eacccf939c1>.

I tested the module on NixOS and I am enthusiastic about this being merged in nixpkgs!
