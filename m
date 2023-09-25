From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insulator2: init at 2.12.2
Date: Mon, 25 Sep 2023 09:06:53 +0000
Message-ID: <256675.rc1335603057@nixpkgs.nixlore.dev>
In-Reply-To: <256675.patch.60fa50c058fc@nixpkgs.nixlore.dev>
References: <256675@nixpkgs.nixlore.dev> <256675.patch.60fa50c058fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256675#discussion_r1335603057
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/insulator2/default.nix b/pkgs/applications/misc/insulator2/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-Bi9GCQr7yox5Plc7o0svRKYi1XoK/HDGj1VbW1z4jac=";
> +  };
> +
> +  yarnOfflineCache = fetchYarnDeps {
> +    yarnLock = "${src}/yarn.lock";
> +    hash = "sha256-ih5NSOvYje981SkVfPHm/u2sS1B36kgxpfe9LmQaxdo=";
> +  };

I notice you're using both `hash` and `sha256`. `hash` is the more idiomatic choice, so I recommend changing it to that.
```suggestion
  src = fetchFromGitHub {
    owner = "andrewinci";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-Bi9GCQr7yox5Plc7o0svRKYi1XoK/HDGj1VbW1z4jac=";
  };

  yarnOfflineCache = fetchYarnDeps {
    yarnLock = "${src}/yarn.lock";
    hash = "sha256-ih5NSOvYje981SkVfPHm/u2sS1B36kgxpfe9LmQaxdo=";
  };
```
