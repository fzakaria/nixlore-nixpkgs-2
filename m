From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: init at 1.9.7
Date: Fri, 06 Jan 2023 18:22:43 +0000
Message-ID: <208376.rc1063674853@nixpkgs.nixlore.dev>
In-Reply-To: <208376.patch.f2c75f068dad@nixpkgs.nixlore.dev>
References: <208376@nixpkgs.nixlore.dev> <208376.patch.f2c75f068dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208376#discussion_r1063674853
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/avalanchego/default.nix b/pkgs/applications/networking/avalanchego/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ava-labs";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-Uim2Q3LvNEV0C5/gFdAiXKy2oKbhhc/ifRyz5BIh6zE=";
> +  };
> +
> +  # patch zondax/hid dependency manually on darwin

If we don't patch conditionally on darwin, rewrite the comment here why we need the patch.

E.g. manually update zondax/hid dependency to fix build.
