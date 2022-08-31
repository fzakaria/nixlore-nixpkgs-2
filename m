From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update pytorch (1.12.1), torchaudio (1.13.1), torchvision (0.12.1)
Date: Wed, 31 Aug 2022 20:15:23 +0000
Message-ID: <189013.rc959987844@nixpkgs.nixlore.dev>
In-Reply-To: <189013.patch.9b183572a778@nixpkgs.nixlore.dev>
References: <189013@nixpkgs.nixlore.dev> <189013.patch.9b183572a778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189013#discussion_r959987844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -243,15 +238,17 @@ in buildPythonPackage rec {
> [...]
>    pythonImportsCheck = [
>      "torch"
>    ];
>  
> +  checkInputs = [ hypothesis ninja psutil ];
> +
>    checkPhase = with lib.versions; with lib.strings; concatStringsSep " " [
> +    "runHook preCheck"

Can we make this a multi line string?
