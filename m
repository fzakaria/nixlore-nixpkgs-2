From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blink: init at 0.9.2
Date: Sun, 19 Mar 2023 17:46:42 +0000
Message-ID: <215404.rc1141432721@nixpkgs.nixlore.dev>
In-Reply-To: <215404.patch.811e1cbaf364@nixpkgs.nixlore.dev>
References: <215404@nixpkgs.nixlore.dev> <215404.patch.811e1cbaf364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215404#discussion_r1141432721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/blink/default.nix b/pkgs/development/tools/blink/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  version = "0.9.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "jart";
> +    repo = "blink";
> +    rev = "${version}";
> +    hash = "sha256-GQ1uOZr75CXLQ6aUX4oohJhwsYy41StaZiQRNrD/FXQ=";
> +  };

```suggestion
  };
  
  configureFlags = [
    "CC=${stdenv.cc.targetPrefix}cc"
  ];
```

You are sure we do not want ``makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];`` instead?
