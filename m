From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubberband: 1.8.1 -> 1.8.2
Date: Wed, 03 Jun 2020 04:22:24 +0000
Message-ID: <89168.rc434299542@nixpkgs.nixlore.dev>
In-Reply-To: <89168.patch.6d651f2bb6e4@nixpkgs.nixlore.dev>
References: <89168@nixpkgs.nixlore.dev> <89168.patch.6d651f2bb6e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89168#discussion_r434299542
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rubberband/default.nix b/pkgs/development/libraries/rubberband/default.nix
> @@ -1,20 +1,28 @@
> [...]
>  
> +  # https://github.com/breakfastquay/rubberband/issues/17
> +  postPatch = ''
> +    substituteInPlace Makefile.in --replace \
> +    'cp -f $(JNI_TARGET) $(DESTDIR)$(INSTALL_LIBDIR)/$(JNINAME)$(DYNAMIC_EXTENSION)' \
> +    'test -f $(JNI_TARGET) && cp -f $(JNI_TARGET) $(DESTDIR)$(INSTALL_LIBDIR)/$(JNINAME)$(DYNAMIC_EXTENSION) || true'
> +  '';
> +

do you mind doing a fetchpatch on https://github.com/breakfastquay/rubberband/commit/419a9bcf7066473b0d31e9a8a81fe0b2a8e41fed 
```suggestion
  # https://github.com/breakfastquay/rubberband/issues/17
  # In master, but there hasn't been an official release
  patches = [
    (fetchpatch {
      url = "https://github.com/breakfastquay/rubberband/commit/419a9bcf7066473b0d31e9a8a81fe0b2a8e41fed.patch";
      sha256 = ...;
   })
```
