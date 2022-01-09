From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gforth: 0.7.3 -> 0.7.9_20211111
Date: Sun, 09 Jan 2022 01:52:44 +0000
Message-ID: <146234.rc780725116@nixpkgs.nixlore.dev>
In-Reply-To: <146234.patch.3b050bd9c3a9@nixpkgs.nixlore.dev>
References: <146234@nixpkgs.nixlore.dev> <146234.patch.3b050bd9c3a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146234#discussion_r780725116
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
> @@ -1,19 +1,40 @@
> [...]
> -    sha256 = "1c1bahc9ypmca8rv2dijiqbangm1d9av286904yw48ph7ciz4qig";
> +  src = fetchFromGitHub {
> +    owner = "forthy42";
> +    repo = "gforth";
> +    rev = version;
> +    inherit sha256;
>    };
> +  patches = [ ./fix-install-txt.patch ];

```suggestion

  patches = [
    (fetchpatch {
      url = "https://github.com/forthy42/gforth/commit/c4b880950af5472e48dd3d21fb0767b7b9863676.diff";
      sha256 = "sha256-HZil6RN4JnJcr8amO3KZWWfnm/FmEmGXSXmkXPlpBkE=";
    })
  ];
```
