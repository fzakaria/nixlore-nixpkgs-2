From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Mon, 28 Aug 2023 04:20:10 +0000
Message-ID: <250885.rc1306889523@nixpkgs.nixlore.dev>
In-Reply-To: <250885.patch.271eb0299503@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.patch.271eb0299503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1306889523
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -93,4 +93,6 @@ with pkgs;
>    };
>  
>    pkgs-lib = recurseIntoAttrs (import ../pkgs-lib/tests { inherit pkgs; });
> +
> +  nixpkgsCheckByName = callPackage ./nixpkgs-check-by-name { };

I don't think the package should be hidden, and it should be named as a proper package in snake case. Could you add it to `all-packages.nix` or is that planned for PR 1b?
