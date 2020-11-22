From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rehex: init at 0.3.1
Date: Sun, 22 Nov 2020 05:01:17 +0000
Message-ID: <104510.rc528283092@nixpkgs.nixlore.dev>
In-Reply-To: <104510.patch.cdb23e9abda8@nixpkgs.nixlore.dev>
References: <104510@nixpkgs.nixlore.dev> <104510.patch.cdb23e9abda8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104510#discussion_r528283092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rehex/default.nix b/pkgs/applications/editors/rehex/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      engineering, and everything else.
> +    '';
> +    homepage = "https://github.com/solemnwarning/rehex";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ markus1189 ];
> +    platforms = platforms.all;
> +  };
> +}

```suggestion
{ stdenv
, fetchFromGitHub
, capstone
, jansson
, wxGTK30
, darwin
, libicns
, wxmac
}:

stdenv.mkDerivation rec {
  pname = "rehex";
  version = "0.3.1";

  src = fetchFromGitHub {
    owner = "solemnwarning";
    repo = pname;
    rev = version;
    sha256 = "1yj9a63j7534mmz8cl1ifg2wmgkxmk6z75jd8lkmc2sfrjbick32";
  };

  patchPhase = ''
    substituteInPlace Makefile.osx --replace 'iconutil -c icns -o $@ $(ICONSET)' 'png2icns $@ $(ICONSET)/icon_16x16.png $(ICONSET)/icon_32x32.png $(ICONSET)/icon_128x128.png $(ICONSET)/icon_256x256.png $(ICONSET)/icon_512x512.png'
  '';

  nativeBuildInputs = stdenv.lib.optionals (stdenv.isDarwin) [ libicns ];

  buildInputs = [ capstone jansson ]
  ++ (stdenv.lib.optionals (!stdenv.isDarwin) [ wxGTK30 ])
  ++ (stdenv.lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Carbon Cocoa IOKit wxmac ]));

  makeFlags = [ "prefix=$(out)" ]
  ++ (stdenv.lib.optionals stdenv.isDarwin [ "-f Makefile.osx" ]);

  meta = with stdenv.lib; {
    description = "Reverse Engineers' Hex Editor";
    longDescription = ''
      A cross-platform (Windows, Linux, Mac) hex editor for reverse
      engineering, and everything else.
    '';
    homepage = "https://github.com/solemnwarning/rehex";
    license = licenses.gpl2;
    maintainers = with maintainers; [ markus1189 ];
    platforms = platforms.all;
  };
}
```


or as a patch:

```patch
diff --git a/pkgs/applications/editors/rehex/default.nix b/pkgs/applications/editors/rehex/default.nix
index 2f7083965afc..2454a065e8be 100644
--- a/pkgs/applications/editors/rehex/default.nix
+++ b/pkgs/applications/editors/rehex/default.nix
@@ -1,9 +1,11 @@
-{ capstone
+{ stdenv
 , fetchFromGitHub
+, capstone
 , jansson
-, lib
-, stdenv
 , wxGTK30
+, darwin
+, libicns
+, wxmac
 }:
 
 stdenv.mkDerivation rec {
@@ -17,15 +19,20 @@ stdenv.mkDerivation rec {
     sha256 = "1yj9a63j7534mmz8cl1ifg2wmgkxmk6z75jd8lkmc2sfrjbick32";
   };
 
-  buildInputs = [
-    capstone
-    jansson
-    wxGTK30
-  ];
+  patchPhase = ''
+    substituteInPlace Makefile.osx --replace 'iconutil -c icns -o $@ $(ICONSET)' 'png2icns $@ $(ICONSET)/icon_16x16.png $(ICONSET)/icon_32x32.png $(ICONSET)/icon_128x128.png $(ICONSET)/icon_256x256.png $(ICONSET)/icon_512x512.png'
+  '';
 
-  makeFlags = [ "prefix=$(out)" ];
+  nativeBuildInputs = stdenv.lib.optionals stdenv.isDarwin [ libicns ];
 
-  meta = with lib; {
+  buildInputs = [ capstone jansson ]
+  ++ (stdenv.lib.optionals (!stdenv.isDarwin) [ wxGTK30 ])
+  ++ (stdenv.lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Carbon Cocoa IOKit wxmac ]));
+
+  makeFlags = [ "prefix=$(out)" ]
+  ++ (stdenv.lib.optionals (stdenv.isDarwin) [ "-f Makefile.osx" ]);
+
+  meta = with stdenv.lib; {
     description = "Reverse Engineers' Hex Editor";
     longDescription = ''
       A cross-platform (Windows, Linux, Mac) hex editor for reverse
```

Removed lib input cause we can use stdenv for that and added darwin building support.

If you don't want to maintain the darwin part you can add me as a maintainer and always ping me about it.
