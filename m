From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dotd: add option to emulate behavior of .d folders
Date: Fri, 28 Oct 2022 23:40:16 +0000
Message-ID: <198317.rc1008579677@nixpkgs.nixlore.dev>
In-Reply-To: <198317.patch.60c696e31b14@nixpkgs.nixlore.dev>
References: <198317@nixpkgs.nixlore.dev> <198317.patch.60c696e31b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198317#discussion_r1008579677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/dotd.nix b/nixos/modules/config/dotd.nix
> @@ -0,0 +1,59 @@
> [...]
> +          inherit (item) enable;
> +          restartIfChanged = true;
> +          wantedBy = [ "default.target" ];
> +          script = ''
> +            DOTD_FILE="/etc/${key}"
> +            DOTD_FOLDER="/etc/${key}.d"
> +            mkdir -p "$(dirname "$DOTD_FILE")"
> +            mkdir -p "$DOTD_FILE.d"

```suggestion
            mkdir -p "$(dirname "$DOTD_FILE")" "$DOTD_FILE.d"
```
