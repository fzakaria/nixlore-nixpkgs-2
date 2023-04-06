From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cannelloni: init at 1.1.0
Date: Thu, 06 Apr 2023 03:11:56 +0000
Message-ID: <222367.rc1159240783@nixpkgs.nixlore.dev>
In-Reply-To: <222367.patch.d9a45f203438@nixpkgs.nixlore.dev>
References: <222367@nixpkgs.nixlore.dev> <222367.patch.d9a45f203438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222367#discussion_r1159240783
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cannelloni/default.nix b/pkgs/os-specific/linux/cannelloni/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.0.0";
> +  src = pkgs.fetchFromGitHub {
> +    owner = "mguentner";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "OXag74wHi4o2yp8ETUVAuHgcmv8h60LwxLsFda61O4Y=";
> +  };
> +  buildInputs = with pkgs; [ cmake ] ++ lib.optionals sctpSupport [ lksctp-tools ];

```suggestion
  buildInputs = [ cmake ] ++ lib.optionals sctpSupport [ lksctp-tools ];
```
