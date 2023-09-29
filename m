From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Fri, 29 Sep 2023 13:50:02 +0000
Message-ID: <256590.rc1341390741@nixpkgs.nixlore.dev>
In-Reply-To: <256590.rc1340396620@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.rc1340396620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1341390741
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/libSystem.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/libSystem.nix
> @@ -1,4 +1,4 @@
> -{ stdenvNoCC, buildPackages, MacOSX-SDK }:
> +{ stdenvNoCC, buildPackages, MacOSX-SDK, withLibresolv ? null }:

Maybe we should add a comment explaining the reasoning?
```suggestion
{ stdenvNoCC, buildPackages, MacOSX-SDK
  # Enables unconditional libSystem override
, withLibresolv ? null
}:
```
