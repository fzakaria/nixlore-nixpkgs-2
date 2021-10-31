From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpprestsdk: init at 2.10.18
Date: Sun, 31 Oct 2021 20:59:14 +0000
Message-ID: <143876.rc739875434@nixpkgs.nixlore.dev>
In-Reply-To: <143876.patch.83e8331fca85@nixpkgs.nixlore.dev>
References: <143876@nixpkgs.nixlore.dev> <143876.patch.83e8331fca85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143876#discussion_r739875434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpprestsdk/default.nix b/pkgs/development/libraries/cpprestsdk/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = "cpprestsdk";
> +    rev = "2.10.18";
> +    sha256 = "07qyip57wyzpmlgyz1fri4ljmla7ar3isddvfkm8hzv6q35bx2rn";
> +    fetchSubmodules = true;
> +  };
> +  meta = {

```suggestion
  version = "2.10.18";

  src = fetchFromGitHub {
    owner = "microsoft";
    repo = "cpprestsdk";
    rev = version;
    sha256 = "07qyip57wyzpmlgyz1fri4ljmla7ar3isddvfkm8hzv6q35bx2rn";
    fetchSubmodules = true;
  };

  nativeBuildInputs = [
    cmake gcc9
  ];

  buildInputs = [
    boost165 openssl zlib
  ];

  meta = {
```

Does a newer gcc version work? If not please use gcc9Stdenv. Can we use a newer boost version?
