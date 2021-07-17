From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Sat, 17 Jul 2021 22:19:21 +0000
Message-ID: <128889.rc671750148@nixpkgs.nixlore.dev>
In-Reply-To: <128889.patch.c64bc214efe7@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev> <128889.patch.c64bc214efe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#discussion_r671750148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  LTO = 1;
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  meta = with lib; {
> +    description = "A high performance drop-in replacement for existing unix linkers";
> +    homepage = "https://github.com/rui314/mold";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with maintainers; [ nitsky ];

```suggestion
    maintainers = with maintainers; [ nitsky ];
    broken = stdenv.isAarch64;
```

I was about the merge it when I noticed that aarch64 builds fail.
