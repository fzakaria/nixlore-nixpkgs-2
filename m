From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apacheHttpdPackages: drop mod_evasive, use recurseIntoAttrs for apacheHttpdPackages
Date: Wed, 24 Mar 2021 10:00:57 +0000
Message-ID: <117269.rc600331085@nixpkgs.nixlore.dev>
In-Reply-To: <117269.rc599035419@nixpkgs.nixlore.dev>
References: <117269@nixpkgs.nixlore.dev> <117269.rc599035419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117269#discussion_r600331085
X-GitHub-Login: roberth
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

Putting attributes like these `aliases.nix` is pointless, because it has the same effect as defining it in their rightful place like you do here. Why would you create complicated indirections if it doesn't achieve anything? And clearly it's complicated because two experienced maintainers didn't figure out how to do it correctly.
Let's keep it simple.
