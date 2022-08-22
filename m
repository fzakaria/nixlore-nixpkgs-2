From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: init at 0.8.9
Date: Mon, 22 Aug 2022 12:46:32 +0000
Message-ID: <186669.rc951396200@nixpkgs.nixlore.dev>
In-Reply-To: <186669.rc945913551@nixpkgs.nixlore.dev>
References: <186669@nixpkgs.nixlore.dev> <186669.rc945913551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186669#discussion_r951396200
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    "-X github.com/netbirdio/netbird/client/system.version=${version}"
> +    "-X main.builtBy=nix"
> +  ];
> +
> +  # needs network access
> +  doCheck = false;
> +
> +  CGO_ENABLED = if ui then 1 else 0;

```
toString true == "1"
toString false == ""
```

If an empty string instead of 0 is ok, then indeed just doing `CGO_ENABLED = ui` should work.
