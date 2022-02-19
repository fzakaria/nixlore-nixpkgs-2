From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grcov: init at 0.8.7
Date: Sat, 19 Feb 2022 15:17:55 +0000
Message-ID: <160834.rc810504380@nixpkgs.nixlore.dev>
In-Reply-To: <160834.patch.e79a64629878@nixpkgs.nixlore.dev>
References: <160834@nixpkgs.nixlore.dev> <160834.patch.e79a64629878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160834#discussion_r810504380
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/grcov/default.nix b/pkgs/development/tools/misc/grcov/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      "test_integration_zip_dir"
> +      "test_integration_zip_zip"
> +    ];
> +  skipFlag = test: "--skip " + test;
> +  in builtins.concatStringsSep " " (builtins.map skipFlag skipList);
> +
> +  meta = with lib; {
> +    description = "grcov collects and aggregates code coverage information for multiple source files.";

`description` should be
- small: do not pass 80-char limit (not a hard limit)
- not self-referent: do not use its own name (`grcov` in this example), 
- **not** end with punctuation
- descriptive

Usually you can use the summary from GitHub project page:

```suggestion
    description = "Rust tool to collect and aggregate code coverage data for multiple source files";
```
