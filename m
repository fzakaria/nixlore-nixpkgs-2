From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ytcast: init at version 1.3.0
Date: Thu, 15 Sep 2022 04:14:13 +0000
Message-ID: <191220.rc971506278@nixpkgs.nixlore.dev>
In-Reply-To: <191220.patch.8efcba2e383c@nixpkgs.nixlore.dev>
References: <191220@nixpkgs.nixlore.dev> <191220.patch.8efcba2e383c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191220#discussion_r971506278
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ytcast/default.nix b/pkgs/tools/misc/ytcast/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "MarcoLucidi01";
> +    repo = "ytcast";
> +    rev = "v${version}";
> +    sha256 = "0f45ai1s4njhcvbv088yn10i3vdvlm6wlfi0ijq5gak1dg02klma";
> +  };
> +
> +  vendorSha256 = null;
> +

```suggestion
  ldflags = [ "-X main.progVersion=${version}" ];

```
Otherwise:
```
$ results/ytcast/bin/ytcast -v
ytcast vX.Y.Z-dev
```
