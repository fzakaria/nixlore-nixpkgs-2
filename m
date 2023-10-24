From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonup-rs: init 0.6.0
Date: Tue, 24 Oct 2023 19:18:01 +0000
Message-ID: <259262.rc1370709844@nixpkgs.nixlore.dev>
In-Reply-To: <259262.r1695712259@nixpkgs.nixlore.dev>
References: <259262@nixpkgs.nixlore.dev> <259262.r1695712259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259262#discussion_r1370709844
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/protonup-rs/default.nix b/pkgs/applications/misc/protonup-rs/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "protonup-rs";
> +  version = "0.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "auyer";
> +    repo = "Protonup-rs";
> +    rev = "main";

You should not use the branch name as rev in fetchers, it's not reproducible, you should explicitly specify a commit or tag
```suggestion
    rev = "v${version}";
```
