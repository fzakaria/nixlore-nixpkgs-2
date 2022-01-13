From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Thu, 13 Jan 2022 02:37:48 +0000
Message-ID: <152626.rc783588674@nixpkgs.nixlore.dev>
In-Reply-To: <152626.rc776668447@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev> <152626.rc776668447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#discussion_r783588674
X-GitHub-Login: ankhers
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

> I don't know about an official guideline, but as a cockroach user I'd expect from a good distribution that it's possible to update without leaving out versions.

Going forward we can do a more sensible upgrade path. The biggest problem is that this has been left unmaintained for a while. So users should expect a large upgrade in one go.
