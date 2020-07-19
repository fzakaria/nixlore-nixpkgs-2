From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exim: add DMARC support
Date: Sun, 19 Jul 2020 18:12:55 +0000
Message-ID: <93357.rc456938260@nixpkgs.nixlore.dev>
In-Reply-To: <93357.rc456879287@nixpkgs.nixlore.dev>
References: <93357@nixpkgs.nixlore.dev> <93357.rc456879287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93357#discussion_r456938260
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libopendmarc/default.nix b/pkgs/development/libraries/libopendmarc/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "trusteddomainproject";
> +    repo = "opendmarc";
> +    rev = "rel-opendmarc-${builtins.replaceStrings [ "." ] [ "-" ] version}";
> +    sha256 = "sha256-SQH85FLfVEEtYhR1+A1XxCDMiTjDgLQX6zifbLxCa5c=";
> +  };

Sorry, I meant immediately after. So:

```nix
  version = "1.3.3";

  src = fetchFromGitHub {
    owner = "trusteddomainproject";
    repo = "opendmarc";
    rev = "rel-opendmarc-${builtins.replaceStrings [ "." ] [ "-" ] version}";
    sha256 = "sha256-SQH85FLfVEEtYhR1+A1XxCDMiTjDgLQX6zifbLxCa5c=";
  };

  nativeBuildInputs = [ autoreconfHook ];
```
