From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: enable on all platforms supported by go
Date: Mon, 17 Oct 2022 07:57:16 +0000
Message-ID: <196368.rc996724539@nixpkgs.nixlore.dev>
In-Reply-To: <196368.patch.dfd81e4405d2@nixpkgs.nixlore.dev>
References: <196368@nixpkgs.nixlore.dev> <196368.patch.dfd81e4405d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196368#discussion_r996724539
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/victoriametrics/default.nix b/pkgs/servers/nosql/victoriametrics/default.nix
> @@ -36,6 +36,6 @@ buildGoModule rec {
>      license = licenses.asl20;
>      maintainers = with maintainers; [ yorickvp ivan ];
>      changelog = "https://github.com/VictoriaMetrics/VictoriaMetrics/releases/tag/v${version}";
> -    platforms = [ "x86_64-linux" ];
> +    inherit (go.meta) platforms;

Redundant, it is the default for `buildGoModule`.
```suggestion
```
