From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmymoney: 5.1.1 -> 5.1.2
Date: Tue, 28 Dec 2021 23:07:37 +0000
Message-ID: <152521.rc776099167@nixpkgs.nixlore.dev>
In-Reply-To: <152521.rc776097643@nixpkgs.nixlore.dev>
References: <152521@nixpkgs.nixlore.dev> <152521.rc776097643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152521#discussion_r776099167
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
> @@ -10,48 +17,36 @@
> [...]
> -    # Within the embedded Python interpreter, sys.argv is unavailable, so let's
> -    # assign it to a dummy value so that the assignment of sys.argv[0] injected
> -    # by patchPythonScript doesn't fail:
> -    sed -i -e '1i import sys; sys.argv = [""]' \
> -      "$out/share/kmymoney/weboob/kmymoneyweboob.py"
> +  preFixup = ''
> +    qtWrapperArgs+=(
> +      --prefix PYTHONPATH : "${python}/${python.sitePackages}"

Does someone know enough about the interactions between C++ and Python to find out how to set `$PYTHONPATH` in https://github.com/KDE/kmymoney/blob/v5.1.2/kmymoney/plugins/weboob/interface/weboobinterface.cpp?
