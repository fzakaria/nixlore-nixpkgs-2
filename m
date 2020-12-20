From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xed: init at 12.0.1
Date: Sun, 20 Dec 2020 22:39:21 +0000
Message-ID: <107273.rc546446521@nixpkgs.nixlore.dev>
In-Reply-To: <107273.patch.84c9c2ae5437@nixpkgs.nixlore.dev>
References: <107273@nixpkgs.nixlore.dev> <107273.patch.84c9c2ae5437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107273#discussion_r546446521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xed/default.nix b/pkgs/development/libraries/xed/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dontInstall = true; # already installed during buildPhase
> +
> +  meta = {
> +    description = "Intel X86 Encoder Decoder (Intel XED)";
> +    homepage    = "https://intelxed.github.io/";
> +    license     = stdenv.lib.licenses.apsl20;
> +    platforms   = stdenv.lib.platforms.unix;
> +    maintainers = with stdenv.lib.maintainers; [ arturcygan ];

```suggestion
  meta = with stdenv.lib; {
    description = "Intel X86 Encoder Decoder (Intel XED)";
    homepage    = "https://intelxed.github.io/";
    license     = licenses.apsl20;
    platforms   = platforms.unix;
    maintainers = with maintainers; [ arturcygan ];
```
