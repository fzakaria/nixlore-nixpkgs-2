From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-fsmonitor: init at 0.3.3
Date: Wed, 31 Jan 2024 22:27:04 +0000
Message-ID: <258773.rc1473548458@nixpkgs.nixlore.dev>
In-Reply-To: <258773.r1854995705@nixpkgs.nixlore.dev>
References: <258773@nixpkgs.nixlore.dev> <258773.r1854995705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258773#discussion_r1473548458
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36247,6 +36247,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Cocoa;
>    };
>  
> +  unison-fsmonitor = callPackage ../by-name/un/unison-fsmonitor/package.nix {
> +    inherit (darwin.apple_sdk.frameworks) CoreServices;
> +  };
> +

This is confusing. `pkgs/by-name` is intended to automatically include packages and should eliminate the need to manually add them to `all-packages.nix`. Maybe this could also break something in the future.

Please just use `darwin.apple_sdk.frameworks.CoreServices` in your package.
