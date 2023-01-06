From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: init at 1.9.7
Date: Fri, 06 Jan 2023 14:33:16 +0000
Message-ID: <208376.rc1063482302@nixpkgs.nixlore.dev>
In-Reply-To: <208376.patch.f2c75f068dad@nixpkgs.nixlore.dev>
References: <208376@nixpkgs.nixlore.dev> <208376.patch.f2c75f068dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208376#discussion_r1063482302
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/avalanchego/default.nix b/pkgs/applications/networking/avalanchego/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "ava-labs";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-Uim2Q3LvNEV0C5/gFdAiXKy2oKbhhc/ifRyz5BIh6zE=";
> +  };
> +

```suggestion
# patch zondax/hid dependency manually on darwin until https://github.com/ava-labs/avalanchego/pull/1194 is merged
  overrideModAttrs = (_: lib.optionalAttrs stdenv.isDarwin {
    postPatch = ''
      export HOME=$(mktemp -d)
      go get github.com/zondax/hid@v0.9.1
    '';
  });
```
Edit: use patch instead.
