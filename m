From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-tui: 1.0.1 -> 1.1.3
Date: Sun, 03 Apr 2022 12:59:03 +0000
Message-ID: <165937.rc841219034@nixpkgs.nixlore.dev>
In-Reply-To: <165937.rc838028827@nixpkgs.nixlore.dev>
References: <165937@nixpkgs.nixlore.dev> <165937.rc838028827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165937#discussion_r841219034
X-GitHub-Login: liff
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

Replaced with `testVersion`.
