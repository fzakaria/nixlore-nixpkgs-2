From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Thu, 30 Dec 2021 18:06:15 +0000
Message-ID: <152626.rc776823511@nixpkgs.nixlore.dev>
In-Reply-To: <152626.rc776668447@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev> <152626.rc776668447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#discussion_r776823511
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22076,7 +22076,10 @@ with pkgs;
>  
>    cpustat = callPackage ../os-specific/linux/cpustat { };
>  
> -  cockroachdb = callPackage ../servers/sql/cockroachdb { };
> +  inherit (import ../servers/sql/cockroachdb pkgs)
> +    cockroachdb_20_2 cockroachdb_21_1 cockroachdb_21_2;
> +
> +  cockroachdb = cockroachdb_21_2;

> If it is preferable to go the longer way with version updates

I don't know about an official guideline, but as a cockroach user I'd expect from a good distribution that it's possible to update without leaving out versions.

> I just realized it is expecting a throw alias and that you cannot use this to also build the package?

That seems right, I misunderstood that.

> Can we do something in the generic builder that will throw a warning about the version no longer receiving patches?

If you throw a warning in the generic builder it will give a CI failure. But maybe you can put a warning in `aliases.nix`?
