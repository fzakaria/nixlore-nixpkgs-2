From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python310Packages.pygls: 0.13.0 -> 1.0.0, python310Packges.cmake-language-server: 0.1.6 -> unstable-2023-01-08
Date: Sat, 21 Jan 2023 15:28:42 +0000
Message-ID: <211901.rc1083301805@nixpkgs.nixlore.dev>
In-Reply-To: <211901.rc1083301254@nixpkgs.nixlore.dev>
References: <211901@nixpkgs.nixlore.dev> <211901.rc1083301254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211901#discussion_r1083301805
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cmake-language-server/default.nix b/pkgs/development/tools/misc/cmake-language-server/default.nix
> @@ -1,39 +1,33 @@
> [...]
> +    rev = "60c376a5fda29835060687569cb212350a292116";
> +    sha256 = "sha256-vNG43sZy2wMetY5mbgxIoei5jCCj1f8vWiovWtwzbPc=";
>    };
>  
>    patches = [
>      # Test timeouts occasionally cause the build to fail
>      ./disable-test-timeouts.patch
>    ];

Oh it actually uses [PEP 440](https://peps.python.org/pep-0440/), so I think we could then just set it as this for now until the next release:

```suggestion

  PDM_PEP517_SCM_VERSION = "2013.1";
```
