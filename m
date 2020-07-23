From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-task: init at 2.8.1
Date: Thu, 23 Jul 2020 05:18:09 +0000
Message-ID: <93619.rc459219053@nixpkgs.nixlore.dev>
In-Reply-To: <93619.rc458598754@nixpkgs.nixlore.dev>
References: <93619@nixpkgs.nixlore.dev> <93619.rc458598754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93619#discussion_r459219053
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation {
> +  pname   = "go-task";
> +  version = "2.8.1";
> +
> +  src = fetchurl {
> +    url    = "https://github.com/go-task/task/releases/download/v2.8.1/task_linux_amd64.tar.gz";
> +    sha256 = "1fhshi5y7lg479b2lg02swc7alwwgvn1gm4h9yq2bnx6hppnkjn7";
> +  };

The version is `cmd/task/task.go`: https://github.com/go-task/task/blob/86be13ff1f1173479d1c032bc1b9eae67f06f64e/cmd/task/task.go#L19

You should be able to use `substituteInPlace` to replace that by an actual version in `postPatch`. E.g. (untested):

```
  postPatch = ''
    substituteInPlace cmd/task/task.go \
      'version = "master"' 'version = "${version}"'
  '';
```
