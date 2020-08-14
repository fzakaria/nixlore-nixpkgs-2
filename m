From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odafileconverter: init at 21.7.0.0
Date: Fri, 14 Aug 2020 08:25:00 +0000
Message-ID: <95392.rc470482527@nixpkgs.nixlore.dev>
In-Reply-To: <95392.r467393387@nixpkgs.nixlore.dev>
References: <95392@nixpkgs.nixlore.dev> <95392.r467393387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95392#discussion_r470482527
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/odaconverter/default.nix b/pkgs/applications/graphics/odaconverter/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      patchelf --set-rpath '${rpath}' $file
> +    done
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "For converting between different versions of .dwg and .dxf";
> +    homepage = "https://www.opendesign.com/guestfiles/oda_file_converter";
> +    license = stdenv.lib.licenses.unfree;

As you have included `stdenv.lib` above, change this to:
```
license = licenses.unfree;
```
