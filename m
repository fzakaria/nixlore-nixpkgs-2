From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goda: init at 0.5.1
Date: Wed, 06 Jul 2022 09:58:21 +0000
Message-ID: <180317.rc914653348@nixpkgs.nixlore.dev>
In-Reply-To: <180317.patch.307279ddb6fb@nixpkgs.nixlore.dev>
References: <180317@nixpkgs.nixlore.dev> <180317.patch.307279ddb6fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180317#discussion_r914653348
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/goda/default.nix b/pkgs/development/tools/goda/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "loov";
> +    repo = "goda";
> +    rev = "v${version}";
> +    sha256 = "sha256-tXXUDeqGjv6T2eI/VJ+kwPKJLT7D1nO9BaKN5FHS34I=";
> +  };
> +
> +  vendorSha256 = "sha256-OyQEw6mRrRneo3T8wns0doU4lxJYEoilTd30xctLBJ4=";
> +

You can add:
```
  passthru.updateScript = nix-update-script {
    attrPath = pname;
  };
```
for automated future updates.
