From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode, vscodium: 1.73.1 -> 1.74.0
Date: Tue, 13 Dec 2022 16:07:33 +0000
Message-ID: <205080.rc1047369626@nixpkgs.nixlore.dev>
In-Reply-To: <205080.rc1045228687@nixpkgs.nixlore.dev>
References: <205080@nixpkgs.nixlore.dev> <205080.rc1045228687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205080#discussion_r1047369626
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
> @@ -46,12 +46,48 @@ let
> [...]
>  
> +  toExtensionJsonEntry = drv: rec {
> +    identifier = {
> +      id = "${drv.vscodeExtPublisher}.${drv.vscodeExtName}";
> +      uuid = "";
> +    };
> +
> +    version = drv.version;

Yeah I think version should be something required for mktplcRef:

https://github.com/NixOS/nixpkgs/blob/ba51fe35987656ca98f1238f1460e6443357d606/pkgs/applications/editors/vscode/extensions/vscode-utils.nix#L61-L62

https://github.com/NixOS/nixpkgs/blob/126bb19304148f3b6f76c35167932fbcc32648ee/pkgs/applications/editors/vscode/extensions/python/default.nix#L19-L24
