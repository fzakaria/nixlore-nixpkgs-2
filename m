From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nx2elf: init at unstable-2020-05-26
Date: Fri, 16 Apr 2021 16:41:53 +0000
Message-ID: <119493.rc614984529@nixpkgs.nixlore.dev>
In-Reply-To: <119493.patch.786cf4683bb7@nixpkgs.nixlore.dev>
References: <119493@nixpkgs.nixlore.dev> <119493.patch.786cf4683bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119493#discussion_r614984529
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/nx2elf/default.nix b/pkgs/tools/compression/nx2elf/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    install -D nx2elf $out/bin/nx2elf
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/shuffle2/nx2elf";
> +    description = "Convert Nintendo Switch executable files to ELFs";
> +    license = licenses.unfree; # No license specified upstream
> +    platforms = [ "x86_64-linux " ]; # Should work on Darwin as well, but this is untested. aarch64-linux fails.

```suggestion
    platforms = [ "x86_64-linux" ]; # Should work on Darwin as well, but this is untested. aarch64-linux fails.
    broken = stdenv.hostPlatform.isAarch64;
```
