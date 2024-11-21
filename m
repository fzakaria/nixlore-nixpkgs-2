From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Thu, 21 Nov 2024 21:13:08 +0000
Message-ID: <237540.rc1852914404@nixpkgs.nixlore.dev>
In-Reply-To: <237540.patch.8bddbe02c523@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.patch.8bddbe02c523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1852914404
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker/package.nix b/pkgs/by-name/pr/prism-model-checker/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +in
> +symlinkJoin {
> +  name = "prism-model-checker-${prism-model-checker-unwrapped.version}";
> +  nativeBuildInputs = [ makeWrapper ];
> +  paths = [
> +    prism-model-checker-unwrapped
> +    java

O_O Why does Java need to be symlinked here? Doesn't setting the JAVA_HOME work? If not, a comment would be nice
