From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfstream: init at 6.3.5
Date: Tue, 08 Mar 2022 16:45:56 +0000
Message-ID: <162743.rc821860177@nixpkgs.nixlore.dev>
In-Reply-To: <162743.rc819472613@nixpkgs.nixlore.dev>
References: <162743@nixpkgs.nixlore.dev> <162743.rc819472613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162743#discussion_r821860177
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nfstream/default.nix b/pkgs/development/python-modules/nfstream/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "nfstream";
> +  version = "6.3.5";
> +  format = "wheel";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    format = "wheel";

Sorry for the delay :D
I tried to build it from source but got a bunch of errors regarding one of the C files.
```
with import <nixpkgs> {};
with python39Packages;

buildPythonPackage rec {
  pname = "nfstream";
  version = "6.4.2";

  src = fetchFromGitHub {
    owner = "${pname}";
    repo = "${pname}";
    rev = "v${version}";
    sha256 = "sha256-5aYgGBUBbAq1n29r633RYNU7f6aTVItgEodk8sYmpH4=";
  };

  nativeBuildInputs = [
    autoconf automake libtool pkg-config flex bison gettext libjson
  ];

  strictDeps = false;
  
  buildInputs = [
    pkgsStatic.libgpgerror
    pkgsStatic.libgcrypt
    libpcap
    ndpi
    pytest pytest-runner
  ];

  postPatch = ''
    substituteInPlace setup.py \
      --replace "/usr/local/include/ndpi" "${ndpi}/include/ndpi" \
      --replace "/usr/local/lib/libpcap.a" "${libpcap}/lib/libpcap.a" \
      --replace "/usr/local/lib/libndpi.a" "${ndpi}/lib/libndpi.a" \
      --replace "/usr/local/lib/libgcrypt.a" "${pkgsStatic.libgcrypt}/lib/libgcrypt.a" \
      --replace "/usr/local/lib/libgpg-error.a" "${pkgsStatic.libgpg-error}/lib/libgpg-error.a"
  '';
      
  propagatedBuildInputs = with python39Packages; [ psutil numpy dpkt cffi pandas  ];

  meta = with lib; {
    description = "Python Framework for network data analytics";
    homepage = "https://github.com/nfstream/nfstream";
    license = licenses.lgpl3;
    maintainers = with maintainers; [ heph2 ];
  };
}
```
And here's the errors:
https://clbin.com/hB8hO
