From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pista: init at 0.1.5-unstable-2023-02-20
Date: Sat, 24 Aug 2024 20:31:41 +0000
Message-ID: <184768.rc1730124530@nixpkgs.nixlore.dev>
In-Reply-To: <184768.patch.309a71c19492@nixpkgs.nixlore.dev>
References: <184768@nixpkgs.nixlore.dev> <184768.patch.309a71c19492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184768#discussion_r1730124530
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pista/package.nix b/pkgs/by-name/pi/pista/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoHash = "sha256-/jjXwczzXHcK7gSkyjcxUo11S46yzDAWOHpxL7+mR1A=";
> +
> +  meta = with lib; {
> +    description = "a simple {bash, zsh} prompt for programmers";
> +    homepage = "https://github.com/oppiliappan/pista";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ benjajaja ];
> +  };

```suggestion
  meta = {
    description = "Simple {bash, zsh} prompt for programmers";
    homepage = "https://github.com/oppiliappan/pista";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ benjajaja ];
  };
```

We are removing `with lib;` from `meta`.
