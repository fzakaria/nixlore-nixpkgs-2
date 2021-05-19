From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-compose: 0.1.5 -> 0.2.0pre-2021-05-18
Date: Wed, 19 May 2021 08:55:39 +0000
Message-ID: <123591.rc635044496@nixpkgs.nixlore.dev>
In-Reply-To: <123591.rc634978941@nixpkgs.nixlore.dev>
References: <123591@nixpkgs.nixlore.dev> <123591.rc634978941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123591#discussion_r635044496
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman-compose/default.nix b/pkgs/applications/virtualization/podman-compose/default.nix
> @@ -1,12 +1,19 @@
> [...]
> +  # As of May 2021, the latest release (0.1.5) has fewer than half of all
> +  # commits. This project seems to have no release management, so the last
> +  # commit is the best one until proven otherwise.
> +  src = fetchFromGitHub {
> +    repo = "podman-compose";
> +    owner = "containers";
> +    rev = "62d2024feecf312e9591cc145f49cee9c70ab4fe";
> +    sha256 = "sha256:17992imkvi6129wvajsp0iz5iicfmh53i20qy2mzz17kcz30r2pp";

That doesn't work. `-` is for SRI hashes. This is the base32 hash you get from the got/wanted message.
I don't think we need to care about the hash format. They're all supported.
