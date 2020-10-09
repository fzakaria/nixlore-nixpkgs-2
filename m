From: "imalsogreg" <imalsogreg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxconverter-common: init at 1.7.0
Date: Fri, 09 Oct 2020 17:59:12 +0000
Message-ID: <100093.rc502589966@nixpkgs.nixlore.dev>
In-Reply-To: <100093.rc502545671@nixpkgs.nixlore.dev>
References: <100093@nixpkgs.nixlore.dev> <100093.rc502545671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100093#discussion_r502589966
X-GitHub-Login: imalsogreg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnxconverter-common/default.nix b/pkgs/development/python-modules/onnxconverter-common/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "onnxconverter_common";
> +  version = "1.7.0";
> +
> +  propagatedBuildInputs = [ protobuf numpy requests onnx ];
> +  format = "wheel";
> +  src = fetchPypi {
> +    inherit pname version;
> +    format = "wheel";

@jonringer It looks like pypi only provides a wheel: https://pypi.org/project/onnxconverter-common/1.7.0/#files
So are you suggesting that I `fetchFromGitHub` and build from source, rather than using `fetchPypi`?
