From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: Fix CLI clamav programs not finding configuration files
Date: Fri, 20 May 2022 08:45:48 +0000
Message-ID: <173619.rc877896093@nixpkgs.nixlore.dev>
In-Reply-To: <173619.rc877355827@nixpkgs.nixlore.dev>
References: <173619@nixpkgs.nixlore.dev> <173619.rc877355827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173619#discussion_r877896093
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/clamav/default.nix b/pkgs/tools/security/clamav/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    # Flaky test, remove this when https://github.com/Cisco-Talos/clamav/issues/343 is fixed
> -  patches = [ ./remove-freshclam-test.patch ];
> +  patches = [ ./remove-freshclam-test.patch ./sample-cofiguration-file-install-location.patch ];

Ah yes, this makes it much more clearer, I didn't consider context
