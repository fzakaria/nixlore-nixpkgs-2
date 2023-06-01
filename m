From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init `nixVersions.minimum` and fix `lib` tests for all Nix versions
Date: Thu, 01 Jun 2023 17:59:16 +0000
Message-ID: <234070.rc1213499736@nixpkgs.nixlore.dev>
In-Reply-To: <234070.rc1213016006@nixpkgs.nixlore.dev>
References: <234070@nixpkgs.nixlore.dev> <234070.rc1213016006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234070#discussion_r1213499736
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -182,6 +182,20 @@ in lib.makeExtensible (self: {
> [...]
> +      minor = lib.versions.minor minver;
> +      attribute = "nix_${major}_${minor}";
> +      nix = self.${attribute};
> +    in
> +    if ! self ? ${attribute} then
> +      throw "The minimum supported Nix version is ${minver} (declared in lib/minver.nix), but pkgs.nixVersions.${attribute} does not exist."
> +    else
> +      nix;

I think for code that performs validation, it's good for the error case to be in the `then`, even if that leads to a negation.
