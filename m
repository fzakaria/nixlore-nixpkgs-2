From: "astrobeastie" <astrobeastie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Thu, 21 Nov 2024 22:11:35 +0000
Message-ID: <237540.rc1852977014@nixpkgs.nixlore.dev>
In-Reply-To: <237540.rc1852910524@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.rc1852910524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1852977014
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix b/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace prism/install.sh --replace-fail "/bin/mv" "mv"
> +  '';
> +
> +  makeFlags = [ "JAVA_DIR=${java}" ];
> +  preBuild = ''
> +    cd prism

This doesn't work, as there are files used in another folder as well (a modified version of cudd gets built first). If I set sourceRoot to prism, those files are no longer accessible.
