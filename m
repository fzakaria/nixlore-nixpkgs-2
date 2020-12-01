From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php80: init at 8.0.0
Date: Tue, 01 Dec 2020 10:01:03 +0000
Message-ID: <104159.c736368855@nixpkgs.nixlore.dev>
In-Reply-To: <104159@nixpkgs.nixlore.dev>
References: <104159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104159#issuecomment-736368855
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* For Couchbase, the patch above is not sufficient. It needs https://github.com/couchbase/php-couchbase/pull/31 but that does not apply because we only have legacy branch of php-couchbase. We probably need to remove couchbase from `php80.extensions`.

* For blackfire, I pushed c2f1e7b1b0c to master.

* For Imagick, we need:

  ```patch
  --- a/pkgs/development/php-packages/imagick/default.nix
  +++ b/pkgs/development/php-packages/imagick/default.nix
  @@ -1,4 +1,4 @@
  -{ buildPecl, lib, pkgs, pcre' }:
  +{ buildPecl, fetchpatch, lib, pkgs, pcre' }:
   
   buildPecl {
     pname = "imagick";
  @@ -6,6 +6,14 @@ buildPecl {
     version = "3.4.4";
     sha256 = "0xvhaqny1v796ywx83w7jyjyd0nrxkxf34w9zi8qc8aw8qbammcd";
   
  +  patches = [
  +    # Fix compatibility with PHP 8.
  +    (fetchpatch {
  +      url = "https://github.com/Imagick/imagick/pull/336.patch";
  +      sha256 = "nuRdh02qaMx0s/5OzlfWjyYgZG1zgrYnAjsZ/UVIrUM=";
  +    })
  +  ];
  +
     configureFlags = [ "--with-imagick=${pkgs.imagemagick.dev}" ];
     nativeBuildInputs = [ pkgs.pkgconfig ];
     buildInputs = [ pcre' ];
  ```
