From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix failing build on Darwin
Date: Mon, 25 Apr 2022 18:34:37 +0000
Message-ID: <170291.rc857916552@nixpkgs.nixlore.dev>
In-Reply-To: <170291.rc857905420@nixpkgs.nixlore.dev>
References: <170291@nixpkgs.nixlore.dev> <170291.rc857905420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170291#discussion_r857916552
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26495,6 +26495,8 @@ with pkgs;
>    };
>  
>    git = callPackage ../applications/version-management/git-and-tools/git {
> +    inherit (darwin) Security;
> +    inherit (darwin.apple_sdk.frameworks) CoreServices;

Thanks, I merged the two statements.

I tried doing it via the web interface, but Github wasn’t cooperating, so I updated and force-pushed a clean commit.
