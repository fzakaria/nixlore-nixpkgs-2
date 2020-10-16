From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyatv: move pytestCheckHook to checkInputs
Date: Fri, 16 Oct 2020 07:05:09 +0000
Message-ID: <100499.rc506105973@nixpkgs.nixlore.dev>
In-Reply-To: <100499.patch.f0719a0115e6@nixpkgs.nixlore.dev>
References: <100499@nixpkgs.nixlore.dev> <100499.patch.f0719a0115e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100499#discussion_r506105973
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyatv/default.nix b/pkgs/development/python-modules/pyatv/default.nix
> @@ -11,15 +11,20 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "83d86fac517d33a1e3063a547ee2a520fde74c74a1b95cb5a6f20afccfd59843";
> +  src = fetchFromGitHub {
> +    owner = "postlund";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "v${version}";
```
