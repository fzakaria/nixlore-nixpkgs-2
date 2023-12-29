From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Fri, 29 Dec 2023 08:16:35 +0000
Message-ID: <194908.rc1438084658@nixpkgs.nixlore.dev>
In-Reply-To: <194908.patch.a165bb948013@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev> <194908.patch.a165bb948013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#discussion_r1438084658
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31595,40 +31595,56 @@ with pkgs;
> [...]
> +    callPackage ../applications/networking/browsers/firefox-bin/darwin.nix {
> +      channel = "release";
> +      generated = import ../applications/networking/browsers/firefox-bin/release_sources.nix;
> +    }
> +  else
> +    wrapFirefox firefox-bin-unwrapped {
> +      pname = "firefox-bin";
> +    };

Hm, this kinda violates the DRY principle. Perhaps turning wrapFirefox into the identity function on Darwin would be simpler?
