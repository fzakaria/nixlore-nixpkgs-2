From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinystatus: init at unstable-2021-07-09
Date: Wed, 11 May 2022 08:33:27 +0000
Message-ID: <172373.rc870023002@nixpkgs.nixlore.dev>
In-Reply-To: <172373.patch.294742618e53@nixpkgs.nixlore.dev>
References: <172373@nixpkgs.nixlore.dev> <172373.patch.294742618e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172373#discussion_r870023002
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tinystatus/default.nix b/pkgs/tools/networking/tinystatus/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "sha256-FvQwibm6F10l9/U3RnNTGu+C2JjHOwbv62VxXAfI7/s=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 tinystatus $out/bin/tinystatus
> +    wrapProgram $out/bin/tinystatus \
> +      --set PATH "${lib.makeBinPath [stdenvNoCC curl netcat unixtools.ping coreutils mktemp findutils gnugrep]}"

```suggestion
      --set PATH "${lib.makeBinPath [ curl netcat unixtools.ping ]}"
```

should at least drop `stdenvNoCC` from this. I think I'd only include `curl` `netcat` and `ping` personally unless the script specifically uses gnu grep exclusive features.
