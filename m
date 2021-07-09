From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] psi-plus: add more build options
Date: Fri, 09 Jul 2021 11:15:13 +0000
Message-ID: <129710.rc666872740@nixpkgs.nixlore.dev>
In-Reply-To: <129710.rc666857708@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev> <129710.rc666857708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710#discussion_r666872740
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -21,20 +43,30 @@ mkDerivation rec {
> [...]
> +    "-DBUILD_PSIMEDIA=${if enablePsiMedia then "ON" else "OFF"}"
> +  ] ++ (
> +    assert builtins.all builtins.isString extraCmakeFlags; extraCmakeFlags
> +  );
> +
> +  nativeBuildInputs =
> +    [ cmake qttools ]
> +    ++ lib.optional enablePsiMedia pkg-config;

@SuperSandro2000 if I compare this suggestion with another one:

``` nix
buildInputs = [
# ...
++ lib.optional (chatType == "webengine") qtwebengine;
```

``` nix
nativeBuildInputs = [ cmake qttools ]
  ++ lib.optional enablePsiMedia pkg-config;
```

They have different indentation level for their last lines. What is the intention of these suggestions?
