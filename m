From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitch-tui: init at 1.6.0
Date: Tue, 26 Jul 2022 03:03:28 +0000
Message-ID: <182403.rc929482514@nixpkgs.nixlore.dev>
In-Reply-To: <182403.patch.abde83f391ed@nixpkgs.nixlore.dev>
References: <182403@nixpkgs.nixlore.dev> <182403.patch.abde83f391ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182403#discussion_r929482514
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/twitch-tui/default.nix b/pkgs/applications/networking/instant-messengers/twitch-tui/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "Xithrius";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-144yn/QQPIZJOgqKFUWjB7KCmEKfNpj6XjMGhTpQdEQ=";
> +  };
> +
> +  OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
> +  OPENSSL_INCLUDE_DIR = "${openssl.dev}/include";

```suggestion
  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ openssl ];
```

That's what pkg-config is for. :smiley_cat:
