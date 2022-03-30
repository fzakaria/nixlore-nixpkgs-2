From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-tui: 1.0.1 -> 1.1.3
Date: Wed, 30 Mar 2022 01:16:54 +0000
Message-ID: <165937.rc838028827@nixpkgs.nixlore.dev>
In-Reply-To: <165937.patch.a2b2594adea6@nixpkgs.nixlore.dev>
References: <165937@nixpkgs.nixlore.dev> <165937.patch.a2b2594adea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165937#discussion_r838028827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/s-tui/default.nix b/pkgs/tools/system/s-tui/default.nix
> @@ -1,25 +1,44 @@
> [...]
> +
> +    # Crashes in aarch64 sandbox due lack of CPU frequency info.
> +    tests = if stdenv.isAarch64 then { } else {
> +      json-output = runCommand "${pname}-test" { nativeBuildInputs = [ jq gnugrep ]; } ''
> +        ${s-tui}/bin/s-tui --json | jq -r .Util.Avg > "$out"
> +        egrep '^[[:digit:]]+(\.[[:digit:]]+)?$' "$out"
> +      '';
> +    };

This should be checkPhase of buildPythonPackage.
