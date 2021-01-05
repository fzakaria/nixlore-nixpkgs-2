From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soldat-unstable: init at unstable-2020-11-26; gamenetworkingsockets: init at 1.2.0
Date: Tue, 05 Jan 2021 01:06:55 +0000
Message-ID: <108436.rc551659353@nixpkgs.nixlore.dev>
In-Reply-To: <108436.patch.a6098504e1b3@nixpkgs.nixlore.dev>
References: <108436@nixpkgs.nixlore.dev> <108436.patch.a6098504e1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108436#discussion_r551659353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gamenetworkingsockets/default.nix b/pkgs/development/libraries/gamenetworkingsockets/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ninja go ];
> +
> +  cmakeFlags = [ "-G Ninja" ];
> +
> +  # tmp home for go
> +  preBuild = "export HOME=\"$(mktemp -d)\"";

```suggestion
  preBuild = ''
    export HOME="$(mktemp -d)"
  '';
```
