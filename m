From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.22.08 -> 6.24.00
Date: Sun, 16 Jan 2022 13:48:29 +0000
Message-ID: <125802.rc785443812@nixpkgs.nixlore.dev>
In-Reply-To: <125802.patch.ffced8d681f9@nixpkgs.nixlore.dev>
References: <125802@nixpkgs.nixlore.dev> <125802.patch.ffced8d681f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125802#discussion_r785443812
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -28,18 +28,27 @@ stdenv.mkDerivation rec {
> [...]
>      patchShebangs build/unix/
>    '' + lib.optionalString noSplash ''
>      substituteInPlace rootx/src/rootx.cxx --replace "gNoLogo = false" "gNoLogo = true"
>    '';
>  
>    cmakeFlags = [
>      "-Drpath=ON"
> +    "-DCMAKE_CXX_STANDARD=17"

Why was this needed? In c++11 and c++14 code this can cause errors like
```
In file included from /nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TString.h:29,
                 from /nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TCollection.h:29,
                 from /nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TSeqCollection.h:25,
                 from /nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TObjArray.h:25,
                 from /nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TClonesArray.h:25,
                 from ../StSpinPool/StJetEvent/StJetEvent.cxx:7:
/nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/ROOT/RStringView.hxx:84:17: error: expected type-specifier
   84 |        operator std::string_view() const { return std::string_view(fData,fLength); }
      |                 ^~~
In file included from /nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TCollection.h:29,
                 from /nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TSeqCollection.h:25,
                 from /nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TObjArray.h:25,
                 from /nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TClonesArray.h:25,
                 from ../StSpinPool/StJetEvent/StJetEvent.cxx:7:
/nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TString.h:115:13: error: expected type-specifier
  115 |    operator std::string_view() const { return std::string_view(Data(),fExtent); }
      |             ^~~
/nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TString.h:280:32: error: ‘string_view’ in namespace ‘std’ does not name a type
  280 |    explicit TString(const std::string_view &sub);
      |                                ^~~~~~~~~~~
/nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TString.h:280:27: note: ‘std::string_view’ is only available from C++17 onwards
  280 |    explicit TString(const std::string_view &sub);
      |                           ^~~
/nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TString.h:317:37: error: ‘string_view’ in namespace ‘std’ does not name a type
  317 |    TString    &operator=(const std::string_view &s);
      |                                     ^~~~~~~~~~~
/nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TString.h:317:32: note: ‘std::string_view’ is only available from C++17 onwards
  317 |    TString    &operator=(const std::string_view &s);
      |                                ^~~
/nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TString.h:444:9: error: ‘string_view’ in namespace ‘std’ does not name a type
  444 |    std::string_view View() const { return std::string_view(GetPointer(),Length()); }
      |         ^~~~~~~~~~~
/nix/store/rp2sd4kxrzgq22913q8qqag5b2i8j48z-root-6.24.06/include/TString.h:444:4: note: ‘std::string_view’ is only available from C++17 onwards
  444 |    std::string_view View() const { return std::string_view(GetPointer(),Length()); }
      |    ^~~
```
