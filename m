From: "deemp" <deemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions: add 40K VSCode extensions
Date: Sat, 31 Dec 2022 06:50:18 +0000
Message-ID: <208456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208456
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Packaging request

Hi! I'd like to incorporate 40K VSCode extensions into `nixpkgs`. Please, help me do this if you find this idea OK. 

## VSCode extensions

There are available via APIs approx. 40K extensions for VSCode on [vscode-marketplace](https://marketplace.visualstudio.com/vscode) and approx. 2K on [open-vsx](https://open-vsx.org/). @AmeerTaweel and me made a GH action to write Nix expressions for them into a flake. See the [repo](https://github.com/nix-community/nix-vscode-extensions). The [action](https://github.com/nix-community/nix-vscode-extensions/actions) is pretty stable and runs daily.

## Use case

I got used to providing VSCodium with extensions on a per-project basis. That is, VSCodium for each of the projects has another set of extensions. 

There is a [template](https://github.com/nix-community/nix-vscode-extensions#how-to-use) that you may try. Sometimes, it's necessary to reboot the system for VSCodium to see the extensions.

## Note

### UPD
We got a permission to access VS Marketplace. See [comment](https://github.com/NixOS/nixpkgs/issues/208456#issuecomment-1382402403)

### UPD 1
To calculate a SHA of an extension, we have to download it via `nix`. So, we have to obtain the Offerings. It is permitted in case of our action. I asked if the users of our flake may access the Marketplace API when evaluating our flake. See the [comment](https://github.com/NixOS/nixpkgs/issues/208456#issuecomment-1422850850).

### Terms of use
According to the VSCode Marketplace [Terms of Use](https://cdn.vsassets.io/v/M190_20210811.1/_content/Microsoft-Visual-Studio-Marketplace-Terms-of-Use.pdf) 
"You may not access, search, obtain or attempt to obtain any Offerings, materials, or
information through any means other than Microsoft’s publicly supported interfaces (including, without
limitation, through automated harvesting, ‘spidering’ or ‘scraping’ the Marketplace)."

We use [nvfetcher](https://github.com/berberman/nvfetcher) to generate expressions for extensions. So, hopefully, we obtain no Offerings but rather info about them. And we obtain such info via a publicly available Marketplace API.

An example of what we get:

```nix
dbaeumer-vscode-eslint = {
    pname = "dbaeumer-vscode-eslint";
    version = "2.3.0";
    src = fetchurl {
      url = "https://dbaeumer.gallery.vsassets.io/_apis/public/gallery/publisher/dbaeumer/extension/vscode-eslint/2.3.0/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage";
      name = "vscode-eslint-2.3.0.zip";
      sha256 = "sha256-fR/glHPANL1Jg7rN3Dfzw3+ISiTXb+pWvj0sqgpYGS0=";
    };
    name = "vscode-eslint";
    marketplacePublisher = "dbaeumer";
    marketplaceName = "vscode-eslint";
    publisher = "dbaeumer";
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208456
