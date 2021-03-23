From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apacheHttpdPackages: drop mod_evasive, use recurseIntoAttrs for apacheHttpdPackages
Date: Tue, 23 Mar 2021 23:53:55 +0000
Message-ID: <117269.rc600039541@nixpkgs.nixlore.dev>
In-Reply-To: <117269.rc599035419@nixpkgs.nixlore.dev>
References: <117269@nixpkgs.nixlore.dev> <117269.rc599035419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117269#discussion_r600039541
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17990,7 +17990,7 @@ in
>  
>      mod_dnssd = callPackage ../servers/http/apache-modules/mod_dnssd { };
>  
> -    mod_evasive = callPackage ../servers/http/apache-modules/mod_evasive { };
> +    mod_evasive = throw "mod_evasive is not supported on Apache httpd 2.4";

@roberth completely random ping, but you seem like the type of person who might know the answer to this :smile:

How to properly remove `apacheHttpdPackages.mod_evasive`? If I add `apacheHttpdPackages.mod_evasive` into `aliases.nix` then every attribute under `apacheHttpdPackages` becomes unusable.

Thanks!
