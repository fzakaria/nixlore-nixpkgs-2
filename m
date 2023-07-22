From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Sat, 22 Jul 2023 22:27:35 +0000
Message-ID: <238378.rc1271354870@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.67424e70c8a9@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.67424e70c8a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1271354870
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hfst-ospell/default.nix b/pkgs/development/libraries/hfst-ospell/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    pkg-config
> +  ];
> +  src = fetchFromGitHub {
> +    owner = "hfst";
> +    repo = "hfst-ospell";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-16H1nbAIe+G71+TnlLG0WnH9LktZwmc0d0O+oYduH1k=";
> +  };

```suggestion

  src = fetchFromGitHub {
    owner = "hfst";
    repo = "hfst-ospell";
    rev = "refs/tags/v${version}";
    hash = "sha256-16H1nbAIe+G71+TnlLG0WnH9LktZwmc0d0O+oYduH1k=";
  };

  buildInputs = [
    icu
    libarchive
    libxmlxx
  ];

  nativeBuildInputs = [
    autoreconfHook
    pkg-config
  ];

```
