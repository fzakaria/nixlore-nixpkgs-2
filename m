From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] codeql: 2.8.2 -> 2.8.5
Date: Thu, 14 Apr 2022 22:44:03 +0000
Message-ID: <168571.rc850866825@nixpkgs.nixlore.dev>
In-Reply-To: <168571.patch.96e14fcd702d@nixpkgs.nixlore.dev>
References: <168571@nixpkgs.nixlore.dev> <168571.patch.96e14fcd702d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168571#discussion_r850866825
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
> @@ -2,17 +2,20 @@
> [...]
>    src = fetchzip {
>      url = "https://github.com/github/codeql-cli-binaries/releases/download/v${version}/codeql.zip";
> -    sha256 = "sha256-F0tr4oQPgusLVCP5jSCYxl/xHbZLrVXd2FFYSJY3PPs=";
> +    sha256 = "1b3wwj2x77kr9pw4ddxphpxm82b1rgx9jy7x8wb1isbxdnm434hx";
>    };
>  
> +  # needed until codeql/csharp/tools/linux64/libcoreclrtraceptprovider.so updates its liblttng-ust dependency from liblttng-ust.so.0 to liblttng-ust.so.1
> +  autoPatchelfIgnoreMissingDeps=true;

```suggestion
  autoPatchelfIgnoreMissingDeps = true;
```
