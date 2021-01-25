From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.hashicorp.terraform: Init at 2.3.0
Date: Mon, 25 Jan 2021 12:18:40 +0000
Message-ID: <110505.c766777275@nixpkgs.nixlore.dev>
In-Reply-To: <110505@nixpkgs.nixlore.dev>
References: <110505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110505#issuecomment-766777275
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When users typically install the package to VSCode (without nix) it also doesn't install the language server, no?

When you install the extension and you open a `.tf` file it will try to download the language server. The only way to not make it auto-download, is to manually set the option: `terraform.languageServer.pathToBinary`. Otherwise, it will always check the installation and will download or update it. The issue with nix is, that the store is read-only so it has no way to install it, which causes that error.

---

Here are some other extensions that also have the language server bundled:
- [ms-python.python](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/vscode-extensions/python/default.nix)
- [PR ms-dotnettools.csharp](https://github.com/NixOS/nixpkgs/pull/100181)
