From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tageditor: 3.3.10 -> 3.7.5
Date: Sat, 10 Sep 2022 07:19:49 +0000
Message-ID: <190151.rc967611843@nixpkgs.nixlore.dev>
In-Reply-To: <190151.patch.33b4303a8cda@nixpkgs.nixlore.dev>
References: <190151@nixpkgs.nixlore.dev> <190151.patch.33b4303a8cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190151#discussion_r967611843
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tagparser/default.nix b/pkgs/development/libraries/tagparser/default.nix
> @@ -1,29 +1,34 @@
> [...]
> -  ];
> +  buildInputs = [ cpp-utilities zlib ];
>  
> -  meta = with pkgs.lib; {
> +  postPatch = ''
> +    substituteInPlace ./cmake/scripts/generate_iso_language_codes.cmake \
> +    --replace "/usr/bin/cmake" "${cmake}/bin/cmake" \
> +    --replace "/usr/share/iso-codes" "${isocodes}/share/iso-codes"

Did you try using cmake flag:

```
  cmakeFlags = [
    "-DLANGUAGE_FILE_ISO_639_2=${isocodes}/share/iso-codes/json/iso_639-2.json"
  ];
```

See https://github.com/Martchus/tagparser/blob/93da1f1e25bde72a283e26fca6c7e436892645bb/CMakeLists.txt#L213

As for the cmake shebang, I'm not sure it needs patching, because the `CMakeLists.txt` already calls it with `${CMAKE_COMMAND}`:

https://github.com/Martchus/tagparser/blob/93da1f1e25bde72a283e26fca6c7e436892645bb/CMakeLists.txt#L219
