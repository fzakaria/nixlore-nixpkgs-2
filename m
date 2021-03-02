From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Tue, 02 Mar 2021 15:47:10 +0000
Message-ID: <98030.rc585679435@nixpkgs.nixlore.dev>
In-Reply-To: <98030.patch.ce3b4a623f11@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.patch.ce3b4a623f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r585679435
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  # fix libasound.so/libpulse.so not being found
> +  preFixup = ''
> +    ${lib.optionalString alsaSupport "patchelf --add-needed ${alsaLib}/lib/libasound.so $out/lib/libraylib.so.${version}"}
> +    ${lib.optionalString pulseSupport "patchelf --add-needed ${libpulseaudio}/lib/libpulse.so $out/lib/libraylib.so.${version}"}
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
