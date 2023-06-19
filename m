From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdatachannel: init at 0.18.5
Date: Mon, 19 Jun 2023 16:48:02 +0000
Message-ID: <237099.rc1234277836@nixpkgs.nixlore.dev>
In-Reply-To: <237099.patch.840afa1db7fc@nixpkgs.nixlore.dev>
References: <237099@nixpkgs.nixlore.dev> <237099.patch.840afa1db7fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237099#discussion_r1234277836
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdatachannel/default.nix b/pkgs/development/libraries/libdatachannel/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DUSE_NICE=ON"
> +    "-DUSE_SYSTEM_JSON=ON"
> +    "-DUSE_SYSTEM_SRTP=ON"
> +    "-DUSE_SYSTEM_USRSCTP=ON"
> +  ];
> +

```suggestion
  postPatch = ''
    # TODO: Remove when updating to 0.19.x, and add
    # -DUSE_SYSTEM_USRSCTP=ON and -DUSE_SYSTEM_PLOG=ON to cmakeFlags instead
    mkdir -p deps/{usrsctp,plog}
    cp -r --no-preserve=mode ${srcOnly usrsctp}/. deps/usrsctp
    cp -r --no-preserve=mode ${srcOnly plog}/. deps/plog
  '';
```
That allows us to use the nixpkgs versions of usrsctp and plog. The advantage is that if we update usrsctp in nixpkgs, then libdatachannel will also get that updated version.

plog derivation scaffold (you can add me to maintainers if desired)
```
{ lib
, stdenv
, fetchFromGitHub
, cmake
}:

stdenv.mkDerivation rec {
  pname = "plog";
  version = "1.1.9";

  outputs = [ "out" "dev" ];

  src = fetchFromGitHub {
    owner = "SergiusTheBest";
    repo = pname;
    rev = version;
    hash = "sha256-CARTr1EEqXNJtp6XwHhr7aiRBiYR0cClzexpNCMaQJc=";
  };

  nativeBuildInputs = [
    cmake
  ];

  cmakeFlags = [
    "-DPLOG_BUILD_SAMPLES=NO"
  ];

  meta = with lib; {
    description = "Portable, simple and extensible C++ logging library";
    homepage = "https://github.com/SergiusTheBest/plog";
    license = licenses.mit;
    platforms = platforms.linux ++ platforms.darwin;
    maintainers = with maintainers; [ __TODO__ ];
  };
}
```
