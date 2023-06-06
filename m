From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libremines: init at 1.9.1
Date: Tue, 06 Jun 2023 16:10:17 +0000
Message-ID: <236291.rc1219932184@nixpkgs.nixlore.dev>
In-Reply-To: <236291.patch.71580b8cbb8f@nixpkgs.nixlore.dev>
References: <236291@nixpkgs.nixlore.dev> <236291.patch.71580b8cbb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236291#discussion_r1219932184
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/libremines/default.nix b/pkgs/games/libremines/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-CQE7fggRxFI/VatS7NMcIrC78tzqSwkkVC8gK9iKdVY=";
> +  };
> +
> +  nativeBuildInputs = [ cmake wrapQtAppsHook ];
> +
> +  buildInputs = [ qtmultimedia qtwayland ];

```suggestion
  buildInputs = [ qtmultimedia ] ++ lib.optionals stdenv.isLinux [ qtwayland ];
```
