From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 8.1601 -> 9.2-20220928
Date: Tue, 22 Nov 2022 22:40:31 +0000
Message-ID: <201248.rc1029885073@nixpkgs.nixlore.dev>
In-Reply-To: <201248.patch.909cfd2b8dd8@nixpkgs.nixlore.dev>
References: <201248@nixpkgs.nixlore.dev> <201248.patch.909cfd2b8dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201248#discussion_r1029885073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/kyodialog/default.nix b/pkgs/misc/cups/drivers/kyodialog/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    wrapPythonProgramsIn $out/lib/cups/filter "$propagatedBuildInputs"
> +
> +
> +    install -Dm444 usr/share/doc/kyodialog/copyright $out/share/doc/${pname}/copyright
> +
> +  '' + lib.optionalString withQtGui ''
> +    install -D usr/bin/kyoPPDWrite_H $out/bin/kyoPPDWrite_H
> +    install -D usr/bin/kyodialog${ver_maj_min} $out/bin/kyodialog${ver_maj_min}

```suggestion
    install -D usr/bin/kyodialog${ver_maj_min} $out/bin/kyodialog
```
or is the binary hardcoded in places?
