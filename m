From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piglit: init at unstable-2020-10-28
Date: Wed, 28 Oct 2020 15:55:32 +0000
Message-ID: <101941.rc513560543@nixpkgs.nixlore.dev>
In-Reply-To: <101941.rc513541226@nixpkgs.nixlore.dev>
References: <101941@nixpkgs.nixlore.dev> <101941.rc513541226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101941#discussion_r513560543
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/piglit/default.nix b/pkgs/tools/graphics/piglit/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, libxkbcommon
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "piglit";
> +  version = "unstable-2020-10-28";
> +
> +  src = fetchgit {

The same, consider using `fetchFromGitLab`:
```nix
  src = fetchFromGitLab {
    domain = "gitlab.freedesktop.org";
    owner = "mesa";
    repo = "piglit";
    rev = "59e695c16fdcdd4ea4f16365f0e397a93cef7b80";
    sha256 = "03yszpvjx6bgbkfgw2y9lajq498qmrirf24hdv9csxbg4zckw7ck";
  };
```
