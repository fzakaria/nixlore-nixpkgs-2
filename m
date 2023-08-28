From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wofi-wifi-menu: init at 0.18
Date: Mon, 28 Aug 2023 03:35:48 +0000
Message-ID: <216668.rc1306874343@nixpkgs.nixlore.dev>
In-Reply-To: <216668.patch.80d130db46b7@nixpkgs.nixlore.dev>
References: <216668@nixpkgs.nixlore.dev> <216668.patch.80d130db46b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216668#discussion_r1306874343
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wofi-wifi-menu/default.nix b/pkgs/applications/misc/wofi-wifi-menu/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "wofi-wifi-menu";
> +  version = "0.18";
> +
> +  src = fetchFromGitHub {
> +    owner = "fourstepper";
> +    repo = pname;

```suggestion
    repo = "wofi-wifi-menu";
```
This has better support for overrides. If users change the pname, it should not affect `src.repo`.
