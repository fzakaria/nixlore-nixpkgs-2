From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdl: init at unstable-2021-05-06
Date: Wed, 02 Jun 2021 10:38:24 +0000
Message-ID: <125188.rc643835512@nixpkgs.nixlore.dev>
In-Reply-To: <125188.patch.3e7a90626e5f@nixpkgs.nixlore.dev>
References: <125188@nixpkgs.nixlore.dev> <125188.patch.3e7a90626e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125188#discussion_r643835512
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qdl/default.nix b/pkgs/tools/misc/qdl/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "0akrdca4jjdkfdya36vy1y5vzimrc4pp5jm24rmlw8hbqxvj72ri";
> +  };
> +
> +  buildInputs = [ systemd libxml2 ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 ./qdl $out/bin/qdl

```suggestion
    install -Dm755 ./qdl -t $out/bin
```
