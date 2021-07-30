From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: add PYTHONPATH
Date: Fri, 30 Jul 2021 07:14:09 +0000
Message-ID: <132012.rc679704521@nixpkgs.nixlore.dev>
In-Reply-To: <132012.patch.53e85e512bb0@nixpkgs.nixlore.dev>
References: <132012@nixpkgs.nixlore.dev> <132012.patch.53e85e512bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132012#discussion_r679704521
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/xonsh/default.nix b/pkgs/shells/xonsh/default.nix
> @@ -29,6 +29,19 @@ python3Packages.buildPythonApplication rec {
>      find scripts -name 'xonsh*' -exec sed -i -e "s|env -S|env|" {} \;
>      find -name "*.xsh" | xargs sed -ie 's|/usr/bin/env|${coreutils}/bin/env|'
>      patchShebangs .
> +
> +    substituteInPlace scripts/xon.sh \
> +      --replace 'python' "${python3Packages.python}/bin/python"

${python.interpreter}
