From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sun, 29 Oct 2023 00:57:21 +0000
Message-ID: <122608.rc1375341168@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1375341168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/helpers.nix b/pkgs/build-support/flatten-references-graph/helpers.nix
> @@ -0,0 +1,37 @@
> [...]
> +    let
> +      interpreter = "${bash}/bin/bash";
> +    in
> +    writers.makeScriptWriter
> +      {
> +        inherit interpreter;
> +        check = "${interpreter} -n $1";
> +      } "/bin/${name}";

```suggestion
  writeCheckedBashBin = name: writers.makeScriptWriter {
    inherit interpreter;
    check = "${lib.getExe bash} -n $1";
  } "/bin/${name}";
```
