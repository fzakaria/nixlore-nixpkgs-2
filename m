From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Tue, 15 Aug 2023 12:12:15 +0000
Message-ID: <246115.rc1294516696@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1293671511@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1293671511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1294516696
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -34,6 +34,8 @@ rec {
>    inherit (import ./formats/java-properties/default.nix { inherit lib pkgs; })
>      javaProperties;
>  
> +  libconfig = (import ./formats/libconfig/default.nix { inherit lib pkgs; }).format;

I believe there's a significant difference between these two. `json` only uses `callPackage` inside its `generate` function, not for importing the entire format function. But since it ends up as a function, I guess it doesn't matter. I'll go ahead an put it on the generator as well
