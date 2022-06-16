From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] witness: 0.1.8 -> 0.1.10
Date: Thu, 16 Jun 2022 06:31:25 +0000
Message-ID: <177837.rc898740100@nixpkgs.nixlore.dev>
In-Reply-To: <177837.patch.cdc32ee51259@nixpkgs.nixlore.dev>
References: <177837@nixpkgs.nixlore.dev> <177837.patch.cdc32ee51259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177837#discussion_r898740100
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/witness/default.nix b/pkgs/tools/security/witness/default.nix
> @@ -2,25 +2,25 @@
> [...]
> -  vendorSha256 = "sha256-A3fnAWEJ7SeUnDfIIOkbHIhUBRB8INcqMleOLL3LHF0=";
> +  vendorSha256 = "sha256-/NniYty50dO44VUTfVq9b8dbT3le4uZ2ZoDN4IjLBto=";
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
>    # We only want the witness binary, not the helper utilities for generating docs.
> -  subPackages = [ "cmd/witness" ];
> +  # subPackages = [ "cmd/witness" ];

```suggestion
  subPackages = [ "." ];
```

there are multiple `main.go` in the repo that pollute the result, this needs to stay
