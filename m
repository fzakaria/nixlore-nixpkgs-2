From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: 23.7.1.1215-1 -> 23.9.1.962-1
Date: Sun, 29 Oct 2023 23:58:05 +0000
Message-ID: <249159.rc1375552746@nixpkgs.nixlore.dev>
In-Reply-To: <249159.patch.82d14369fd77@nixpkgs.nixlore.dev>
References: <249159@nixpkgs.nixlore.dev> <249159.patch.82d14369fd77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249159#discussion_r1375552746
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
> @@ -47,19 +47,42 @@
> [...]
> +  app = {
> +    corporate = "";
> +    beta = "-beta";
> +    stable = "";
> +  }.${edition};
> +
> +in stdenv.mkDerivation rec {
> +  pname = if edition == "stable" then "yandex-browser-stable" else "yandex-browser-${edition}";

```suggestion
  pname = "yandex-browser-${edition}";
```
