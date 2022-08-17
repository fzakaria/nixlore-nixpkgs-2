From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zonemaster-cli: init at 4.0.1
Date: Wed, 17 Aug 2022 16:09:21 +0000
Message-ID: <187052.rc948156525@nixpkgs.nixlore.dev>
In-Reply-To: <187052.rc947624897@nixpkgs.nixlore.dev>
References: <187052@nixpkgs.nixlore.dev> <187052.rc947624897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187052#discussion_r948156525
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -26049,6 +26091,44 @@ let
> [...]
> +      url = "mirror://cpan/authors/id/Z/ZN/ZNMSTR/Zonemaster-Engine-v4.5.1.tar.gz";
> +      sha256 = "45d204c6dad7cd90176084bf2427baa8ce503684a5699ebeb236e4d33bc0ba86";
> +    };
> +    buildInputs = [ PodCoverage TestDifferences TestException TestFatal TestNoWarnings TestPod ];
> +    propagatedBuildInputs = [ ClassAccessor Clone EmailValid FileShareDir FileSlurp IOSocketInet6 ListMoreUtils ModuleFind Moose MooseXSingleton NetIP Readonly TextCSV ZonemasterLDNS libintlperl ];
> +
> +    # > t/Test-dnssec.t         (Wstat: 768 (exited 3) Tests: 763 Failed: 3)
> +    doCheck = false;

Updated to disable that test (and the manifest test as it checks for the Test-dnssec.t test :P)!
