From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wapm-cli: init at 0.5.5
Date: Fri, 29 Jul 2022 13:55:40 +0000
Message-ID: <183477.rc933299589@nixpkgs.nixlore.dev>
In-Reply-To: <183477.rc933260475@nixpkgs.nixlore.dev>
References: <183477@nixpkgs.nixlore.dev> <183477.rc933260475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183477#discussion_r933299589
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/wapm/cli/default.nix b/pkgs/tools/package-management/wapm/cli/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    ++ (with darwin.apple_sdk.frameworks; [ Security SystemConfiguration ]);
> +in buildRustPackage {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    inherit owner repo sha256;
> +    rev = "v${version}";
> +  };

I'll make this change, but personally I'm not a fan of this seemingly standard pattern. I much prefer keeping values that change with each version in one place where it's clear to all what needs to change. With the suggested pattern here, there are no clear indicators of that. Furthermore, I avoid `rec` whenever possible and hope that Nixpkgs eventually comes to discourage its use.
