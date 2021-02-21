From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysqltuner: add password list to output
Date: Sun, 21 Feb 2021 00:04:30 +0000
Message-ID: <113798.rc579726193@nixpkgs.nixlore.dev>
In-Reply-To: <113798.rc579715394@nixpkgs.nixlore.dev>
References: <113798@nixpkgs.nixlore.dev> <113798.rc579715394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113798#discussion_r579726193
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mysqltuner/default.nix b/pkgs/tools/misc/mysqltuner/default.nix
> @@ -14,14 +14,19 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
> -    mkdir -p $out/bin
> -    install -m0755 mysqltuner.pl $out/bin/mysqltuner
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +    install -Dm 0755 mysqltuner.pl "$out/bin/mysqltuner"
> +    install -Dm 0644 basic_passwords.txt "$out/bin/basic_passwords.txt"

here it's called `$RPM_BUILD_ROOT%{_datarootdir}`

https://github.com/major/MySQLTuner-perl/blob/026ed6db4f6a715d18ef91113cfacba6a5513c52/build/mysqltuner.spec.tpl#L35

Ubuntu has them in

`/usr/share/mysqltuner/basic_passwords.txt`
`/usr/share/mysqltuner/vulnerabilities.csv`

that seem a good place

https://packages.ubuntu.com/groovy/all/mysqltuner/filelist

please also add `vulnerabilities.csv`
