From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crypto-tracker: init at 0.1.8
Date: Tue, 08 Aug 2023 03:04:06 +0000
Message-ID: <247806.rc1286548724@nixpkgs.nixlore.dev>
In-Reply-To: <247806.patch.cfebc50c3b19@nixpkgs.nixlore.dev>
References: <247806@nixpkgs.nixlore.dev> <247806.patch.cfebc50c3b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247806#discussion_r1286548724
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/crypto-tracker/default.nix b/pkgs/tools/misc/crypto-tracker/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "Nox04";
> +    repo   = "crypto-tracker";
> +    rev    = "v${version}";
> +    sha256 = "sha256-8tTaXpHZWcDq0Jfa9Hf258VYwfimLhYjCAzD4X/Ow0s=";
> +  };
> +
> +  vendorSha256 = "sha256-ORdDrZ61u76mz2oZyxfdf7iuo9SnuQeDxESt9lORhgQ=";

Also, using `hash` and `vendorHash` is considered more idiomatic.
```suggestion
    hash = "sha256-8tTaXpHZWcDq0Jfa9Hf258VYwfimLhYjCAzD4X/Ow0s=";
  };

  vendorHash = "sha256-ORdDrZ61u76mz2oZyxfdf7iuo9SnuQeDxESt9lORhgQ=";
```
