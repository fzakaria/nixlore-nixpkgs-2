From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: use buildGoModule
Date: Thu, 07 Jul 2022 00:01:20 +0000
Message-ID: <176200.rc915340990@nixpkgs.nixlore.dev>
In-Reply-To: <176200.patch.2128994aaa9b@nixpkgs.nixlore.dev>
References: <176200@nixpkgs.nixlore.dev> <176200.patch.2128994aaa9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176200#discussion_r915340990
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
> @@ -1,23 +1,56 @@
> [...]
> +    ''
> +      HOME=$(mktemp -d)
> +      # Disable tests requiring local operations
> +      buildFlagsArray+=("-run" "[^(${builtins.concatStringsSep "|" skippedTests})]")
> +    '';
> +
> +  postInstall = ''
> +    # Install shell completions

```suggestion
```
