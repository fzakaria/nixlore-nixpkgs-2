From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.galois: init at 0.0.32
Date: Wed, 10 Aug 2022 20:58:44 +0000
Message-ID: <185879.rc942901006@nixpkgs.nixlore.dev>
In-Reply-To: <185879.patch.70749cfe6568@nixpkgs.nixlore.dev>
References: <185879@nixpkgs.nixlore.dev> <185879.patch.70749cfe6568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185879#discussion_r942901006
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/galois/default.nix b/pkgs/development/python-modules/galois/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  version = "0.0.32";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "mhostetter";
> +    repo = "galois";
> +    rev = "bf1275a815fd21162198ce788633294ad97b4675";

```suggestion
    rev = "refs/tags/v${version}";
```

We can reuse the version number to lookup the tag. Also good so tooling can provide automated updates.
