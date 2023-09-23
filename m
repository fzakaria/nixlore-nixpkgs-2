From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Sat, 23 Sep 2023 20:33:20 +0000
Message-ID: <197607.rc1335064270@nixpkgs.nixlore.dev>
In-Reply-To: <197607.rc1334942104@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev> <197607.rc1334942104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#discussion_r1335064270
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -180,6 +180,115 @@
>      };
>    };
>  
> +  msodbcsql18 =
> +    if stdenv.targetPlatform.isDarwin

@doronbehar, I can think of a few ways to remove the duplication. What would you prefer?

1. Add a `if isDarwin then … else …` block for each attribute. There are 6 attributes that would need this. (FWIW I started doing this and it seems to result in _more_ duplication.)
2. Pull out two functions that each takes the common data and then adds OS-specific attributes, then call the correct one.
3. Keep the variants separate but move them to top-level attributes (e.g. `msodbcsql18Linux`) and then just alias the correct one to `msodbcsql18`.

There might be a better way that I am not aware of.
