From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmid: 1.8 -> 1.8.1
Date: Sun, 04 Dec 2022 11:10:05 +0000
Message-ID: <159180.rc1038950964@nixpkgs.nixlore.dev>
In-Reply-To: <159180.patch.4785545a97b0@nixpkgs.nixlore.dev>
References: <159180@nixpkgs.nixlore.dev> <159180.patch.4785545a97b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159180#discussion_r1038950964
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/gmid/default.nix b/pkgs/servers/gemini/gmid/default.nix
> @@ -1,25 +1,23 @@
> [...]
>  
> -  configurePhase = ''
> -    runHook preConfigure
> -    ./configure PREFIX=$out
> -    runHook postConfigure
> -  '';
> +  configureFlags = [
> +    "PREFIX=${placeholder "out"}"

@heph2 it breaks cross-compilation, since gmid `configure` script doesn't support `--build` and `--host` arguments:
```
gmid-armv7l-unknown-linux-gnueabihf> ./configure: invalid key: --build
```
