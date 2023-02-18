From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-geosite: init at 20230202101858
Date: Sat, 18 Feb 2023 12:29:03 +0000
Message-ID: <216943.rc1111003634@nixpkgs.nixlore.dev>
In-Reply-To: <216943.patch.99892e9bfb14@nixpkgs.nixlore.dev>
References: <216943@nixpkgs.nixlore.dev> <216943.patch.99892e9bfb14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216943#discussion_r1111003634
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/sing-geosite/default.nix b/pkgs/data/misc/sing-geosite/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      if err != nil {
> +        panic(err)
> +      }
> +      err = geosite.Write(outputFile, domainMap)
> +      if err != nil {
> +        panic(err)
> +      }
> +    }

You can use `substituteAll` and keep the replacement `main.go` in its own file.
