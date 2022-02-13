From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitmux: inti at 0.7.10
Date: Sun, 13 Feb 2022 20:24:19 +0000
Message-ID: <154304.rc805410415@nixpkgs.nixlore.dev>
In-Reply-To: <154304.rc805401663@nixpkgs.nixlore.dev>
References: <154304@nixpkgs.nixlore.dev> <154304.rc805401663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154304#discussion_r805410415
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gitmux/default.nix b/pkgs/applications/misc/gitmux/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  vendorSha256 = "sha256-cgQg/ZyKlEQfayoETeKWTEidhvt8dsxrHfPYLgdv8gY=";
> +
> +  # GitHub source does contain a regression test for the module
> +  # but it requires networking as it git clones a repo from github
> +  doCheck = false;
> +
> +  prePatch = ''
> +    substituteInPlace gitmux.go --replace '<<development version>>' "${version}"

Thanks for review, change implemented.
