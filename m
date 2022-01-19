From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ets: init at 0.2.1
Date: Wed, 19 Jan 2022 06:50:55 +0000
Message-ID: <155076.rc787393071@nixpkgs.nixlore.dev>
In-Reply-To: <155076.patch.8d2537a820cc@nixpkgs.nixlore.dev>
References: <155076@nixpkgs.nixlore.dev> <155076.patch.8d2537a820cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155076#discussion_r787393071
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ets/default.nix b/pkgs/tools/misc/ets/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "zmwangx";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-XWIDo5msTMTLr60x1R9cwsiZIDG6G+uHWx8idt4F2iA=";
> +  };
> +
> +  patches = [ ./go-mod.patch ];

With a PR in place this makes it easier to figure out when to drop the patch:
```suggestion
  # https://github.com/zmwangx/ets/pull/18/
  patches = [ (fetchpatch { 
    url = "https://github.com/zmwangx/ets/commit/600ec17a9c86ca63cd022d00439cdc4978e2afa9.patch";
    sha256 = "<TODO>";
  }) ];
```
