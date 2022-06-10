From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinystatus: init at unstable-2021-07-09
Date: Fri, 10 Jun 2022 16:06:11 +0000
Message-ID: <172373.rc894687005@nixpkgs.nixlore.dev>
In-Reply-To: <172373.patch.294742618e53@nixpkgs.nixlore.dev>
References: <172373@nixpkgs.nixlore.dev> <172373.patch.294742618e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172373#discussion_r894687005
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tinystatus/default.nix b/pkgs/tools/networking/tinystatus/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "fc128adf240261ac99ea3e3be8d65a92eda52a73";
> +    sha256 = "sha256-FvQwibm6F10l9/U3RnNTGu+C2JjHOwbv62VxXAfI7/s=";
> +  };
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 tinystatus $out/bin/tinystatus
> +    wrapProgram $out/bin/tinystatus \
> +      --set PATH "${lib.makeBinPath [curl netcat unixtools.ping coreutils mktemp findutils gnugrep]}"

Have you tried running nixpkgs-fmt on this bit?
