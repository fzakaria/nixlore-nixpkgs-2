From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 13 Jul 2023 20:01:35 +0000
Message-ID: <237439.rc1263002536@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1263002536
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/named-hierarchy-files.nix b/pkgs/top-level/named-hierarchy-files.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +Type: AttrsOf Path
> +*/
> +
> +# Because the result might be fairly large, we only want compute it once.
> +# In order to ensure this, we make use of Nix's `import` cache.
> +# This cache memoizes the resulting value of the imported file, notably including any `let in` bindings at the top of the file.
> +# This is why everything here is computed in a `let in` binding at the top.

This could be moved to a test. The test is as simple as `isAttrs (import <this file>)`.
