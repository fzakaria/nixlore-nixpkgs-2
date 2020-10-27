From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fiche: init at version 0.9.1
Date: Tue, 27 Oct 2020 16:44:03 +0000
Message-ID: <101469.rc512854630@nixpkgs.nixlore.dev>
In-Reply-To: <101469.patch.90c318246727@nixpkgs.nixlore.dev>
References: <101469@nixpkgs.nixlore.dev> <101469.patch.90c318246727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101469#discussion_r512854630
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/fiche/default.nix b/pkgs/servers/fiche/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "fiche";
> +    rev = version;
> +    sha256 = "1102r39xw17kip7mjp987jy8na333gw9vxv31f7v8q05cr7d7kfb";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m 0755 fiche $out/bin

```suggestion
    install -Dm755 fiche -t $out/bin
```
And remove `mkdir -p $out/bin`.
