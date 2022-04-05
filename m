From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatweb: init at 0.5.5
Date: Tue, 05 Apr 2022 12:12:47 +0000
Message-ID: <166870.rc842711625@nixpkgs.nixlore.dev>
In-Reply-To: <166870.patch.9b09e3f7ad53@nixpkgs.nixlore.dev>
References: <166870@nixpkgs.nixlore.dev> <166870.patch.9b09e3f7ad53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166870#discussion_r842711625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/whatweb/default.nix b/pkgs/tools/security/whatweb/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "whatweb";
> +    rev = "v${version}";
> +    sha256 = "sha256-HLF55x4C8n8aPO4SI0d6Z9wZe80krtUaGUFmMaYRBIE=";
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace Makefile --replace "/usr/local" "$out"
> +    substituteInPlace Makefile --replace "/usr" "$out"

```suggestion
  postPatch = ''
    substituteInPlace Makefile \
      --replace "/usr/local" "$out" \
      --replace "/usr" "$out"
```
