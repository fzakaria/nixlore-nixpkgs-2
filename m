From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuckr: init at 0.7.0
Date: Thu, 16 Feb 2023 02:37:46 +0000
Message-ID: <216544.rc1107945369@nixpkgs.nixlore.dev>
In-Reply-To: <216544.patch.6657a4d538a0@nixpkgs.nixlore.dev>
References: <216544@nixpkgs.nixlore.dev> <216544.patch.6657a4d538a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216544#discussion_r1107945369
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuckr/default.nix b/pkgs/applications/misc/tuckr/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "tuckr";
> +  version = "0.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "RaphGL";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    repo = "Tuckr";
    rev = version;
```

It is not useful to parameterize `pname`. And this is a clear example why: the repo name is different from pname. (And no, you should not rely on "auto resolution" of URLs).

Also, `"${attr}"` is just the same as `attr`.
