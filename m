From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fnc: init at 0.10
Date: Sun, 27 Mar 2022 12:54:22 +0000
Message-ID: <165667.rc835903462@nixpkgs.nixlore.dev>
In-Reply-To: <165667.patch.cb461a0ea526@nixpkgs.nixlore.dev>
References: <165667@nixpkgs.nixlore.dev> <165667.patch.cb461a0ea526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165667#discussion_r835903462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/fnc/default.nix b/pkgs/applications/version-management/fnc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://fnc.bsdbox.org/tarball/${version}/${pname}-${version}.tar.gz";
> +    sha256 = "1phqxh0afky7q2qmhgjlsq1awbv4254yd8wpzxlww4p7a57cp0lk";
> +  };
> +
> +  buildInputs = [ zlib ncurses ] ++
> +    (lib.optional stdenv.isDarwin libiconv);

```suggestion
  buildInputs = [ libiconv ncurses zlib ];
```
