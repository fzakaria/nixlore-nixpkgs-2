From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenpaste: init at 1.3
Date: Fri, 02 Jun 2023 18:17:55 +0000
Message-ID: <235623.rc1214677027@nixpkgs.nixlore.dev>
In-Reply-To: <235623.patch.84147995a72c@nixpkgs.nixlore.dev>
References: <235623@nixpkgs.nixlore.dev> <235623.patch.84147995a72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235623#discussion_r1214677027
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/lenpaste/default.nix b/pkgs/servers/lenpaste/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    domain = "git.lcomrade.su";
> +    owner = "root";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-d+FjfEbInlxUllWIoVLwQRdRWjxBLTpNHYn+oYU3fBc=";
> +  };
> +
> +  buildInputs = [ git ];

Are you sure this is needed as runtime dependency?
The upstream Dockerfile does not contain `git`.
See https://git.lcomrade.su/root/lenpaste/src/tag/v1.3/Dockerfile

```suggestion
```

Edit: remove `git` from line 1 as well please^^
