From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vscjava.vscode-gradle: init at 3.12.2022110200
Date: Wed, 22 Mar 2023 23:21:11 +0000
Message-ID: <199157.rc1145507322@nixpkgs.nixlore.dev>
In-Reply-To: <199157.rc1131125824@nixpkgs.nixlore.dev>
References: <199157@nixpkgs.nixlore.dev> <199157.rc1131125824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199157#discussion_r1145507322
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2703,6 +2703,18 @@ let
>  
>        ms-vsliveshare.vsliveshare = callPackage ./ms-vsliveshare-vsliveshare { };
>  
> +      vscjava.vscode-gradle = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "vscjava";
> +          publisher = "vscode-gradle";
> +          version = "3.12.2022110200";

I'm struggling to download this extension with `buildVscodeMarketplaceExtension`. If I get it from VS Code marketplace Version History tab I can download it with no issues from <https://marketplace.visualstudio.com/_apis/public/gallery/publishers/vscjava/vsextensions/vscode-gradle/3.12.2023032100/vspackage>.
```console
> nix repl '<nixpkgs>'
> :b pkgs.vscode-utils.buildVscodeMarketplaceExtension {
  mktplcRef = {
    name = "vscjava";
    publisher = "vscode-gradle";
    version = "3.12.2023032100";
    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
  };
}

error: builder for '/nix/store/1d2paxk03rziz1bi26yida6fiwm49n3r-vscode-gradle-vscjava.zip.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://vscode-gradle.gallery.vsassets.io/_apis/public/gallery/publisher/vscode-gradle/extension/vscjava/3.12.2023032100/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   319    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download vscode-gradle-vscjava.zip from any mirror
       For full logs, run 'nix log /nix/store/1d2paxk03rziz1bi26yida6fiwm49n3r-vscode-gradle-vscjava.zip.drv'.
error: 1 dependencies of derivation '/nix/store/c2v8cy7xcldr7q2nwajbgy8c28mfm5qa-vscode-extension-vscode-gradle-vscjava-3.12.2023032100.drv' failed to build
```
