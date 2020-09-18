From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Fri, 18 Sep 2020 16:53:15 +0000
Message-ID: <91291.rc491074407@nixpkgs.nixlore.dev>
In-Reply-To: <91291.patch.80f006170db3@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.patch.80f006170db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r491074407
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22836,18 +22836,10 @@ in
> [...]
> -      };
> -      self = python3;
> -    };
> +    pythonI = pkgs.pythonInterpreters.override { inherit pkgs; };
> +    verString = lib.concatStrings (lib.take 2 (lib.splitVersion pkgs.python3.version));
>    in libsForQt5.callPackage ../applications/networking/browsers/qutebrowser {
> -    python3 = python;
> +    python3 = pythonI."python${verString}";

what is this achieving? seems odd
