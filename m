From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.1
Date: Wed, 28 Jul 2021 11:45:08 +0000
Message-ID: <131741.rc678223776@nixpkgs.nixlore.dev>
In-Reply-To: <131741.patch.6ff611ce4106@nixpkgs.nixlore.dev>
References: <131741@nixpkgs.nixlore.dev> <131741.patch.6ff611ce4106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131741#discussion_r678223776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,153 @@
> [...]
> +  rpclib = stdenv.mkDerivation {
> +    pname = "rpclib";
> +    version = "2.3.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "rpclib";
> +      repo = "rpclib";
> +      rev = "v2.3.0";

```suggestion
  rpclib = stdenv.mkDerivation rec {
    pname = "rpclib";
    version = "2.3.0";

    src = fetchFromGitHub {
      owner = "rpclib";
      repo = "rpclib";
      rev = "v${version}";
```
