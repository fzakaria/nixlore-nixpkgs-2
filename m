From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.11.{1.8356,3.3882} -> 5.11.{9.10046,10.4400}
Date: Mon, 29 Aug 2022 07:15:08 +0000
Message-ID: <188774.rc956970285@nixpkgs.nixlore.dev>
In-Reply-To: <188774.rc956958871@nixpkgs.nixlore.dev>
References: <188774@nixpkgs.nixlore.dev> <188774.rc956958871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188774#discussion_r956970285
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -44,23 +44,23 @@ let
> [...]
> -  version = {
> -    aarch64-darwin =import ./arm64-darwin-version.nix;
> +  versions = {
> +    aarch64-darwin = import ./arm64-darwin-version.nix;
>      x86_64-darwin = import ./x86_64-darwin-version.nix;
>      x86_64-linux = import ./x86_64-linux-version.nix;
> -   }.${system} or throwSystem;
> +  };

I changed it so that all three attributes of `srcs` would have valid URLs. That helped me test that all three URLs are downloadable and have the right hash. Otherwise, two of the three attributes of `srcs` will be spurious URLs that may give 404 errors since they have the wrong version number for that platform (and in fact that is exactly what happens with the current state of the Zoom website).
