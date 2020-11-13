From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flatbuffers: init at 1.12.0
Date: Fri, 13 Nov 2020 12:54:30 +0000
Message-ID: <103554.rc522932038@nixpkgs.nixlore.dev>
In-Reply-To: <103554.patch.871287052704@nixpkgs.nixlore.dev>
References: <103554@nixpkgs.nixlore.dev> <103554.patch.871287052704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103554#discussion_r522932038
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flatbuffers/default.nix b/pkgs/development/python-modules/flatbuffers/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +let
> +  flatbuf = pkgs.flatbuffers;
> +in buildPythonPackage rec {
> +  pname = "flatbuffers";
> +  version = flatbuf.version;
> +  src = flatbuf.src;
> +  sourceRoot = "source/python";
> +

No unit tests seem to be available, you should use `pythonImportsCheck`.
```suggestion
  pythonImportsCheck = [ "flatbuffers" ];
```
