From: "kotatsuyaki" <kotatsuyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RStudio's visual markdown editor stays loading forever
Date: Sun, 15 Jan 2023 05:12:57 +0000
Message-ID: <210826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210826
X-GitHub-Login: kotatsuyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to switch to the "visual editor" for Quarto markdown files, the editor stays loading with a spinning indicator in the middle forever (20 minutes+), without any error messages both on the GUI and on stdout/stderr. See the screenshot below.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run RStudio by `nix run nixpkgs#rstudio`, where my `nixpkgs` is pinned to commit [`b3818a4`](https://github.com/NixOS/nixpkgs/tree/b3818a46e686f24561a28eaa9fcf35e18b8d8e89).
2. Create a Quarto `.qmd` file by clicking `New Blank File` => `Quarto Doc...` in the `Files` panel, and insert the following Markdown content.

   ```markdown
   ---
   title: Test Document
   ---
   
   # Test Heading
   
   ## Test Heading
   
   Test body
   ```
3. On the top-left corner of the editor panel, click `Visual` to switch from the source editor to the visual editor.

### Expected behavior
The visual editor should be able to render the content and provide editing functionalities.

### Screenshots
![Screenshot_20230115_125814](https://user-images.githubusercontent.com/17219127/212523662-840470d6-2122-4632-8e8e-9eb616ba3bc3.png)


### Additional context
rstudio/rstudio#10674 - This closed issue in the RStudio repository suggests that the problem may have something to do with the `RSTUDIO_PANDOC` environment variable.  On my RStudio, the value of this environment variable is a path under RStudio in `/nix/store`:

```R
> Sys.getenv('RSTUDIO_PANDOC')
[1] "/nix/store/1fdbg2jzmmvysbrq3dck04zsjflaln0s-RStudio-2022.07.1+554/lib/rstudio/bin/quarto/bin/tools"
```

However, this path does not exist:

```console
$ ls /nix/store/1fdbg2jzmmvysbrq3dck04zsjflaln0s-RStudio-2022.07.1+554/lib/rstudio/bin/quarto/bin/tools
ls: cannot access '/nix/store/1fdbg2jzmmvysbrq3dck04zsjflaln0s-RStudio-2022.07.1+554/lib/rstudio/bin/quarto/bin/tools': No such file or directory
```

This seems odd, since the Nix derivation for RStudio already [patches the path to be `"@pandoc@"`](https://github.com/NixOS/nixpkgs/blob/b3818a46e686f24561a28eaa9fcf35e18b8d8e89/pkgs/applications/editors/rstudio/pandoc-nix-path.patch) and [uses `substituteInPlace` to replace `@pandoc@`](https://github.com/NixOS/nixpkgs/blob/b3818a46e686f24561a28eaa9fcf35e18b8d8e89/pkgs/applications/editors/rstudio/default.nix#L149) with a path to the `pandoc` binary from Nixpkgs.

### Notify maintainers
@ciil and @cfhammill 

### Metadata

`nixpkgs` pinned in the registry.

```console
$ nix registry list | grep nixpkgs
system flake:nixpkgs path:/nix/store/d02gi2ddx87l037ghfpxg8z7nxkd6f7n-source?lastModified=1673027386&narHash=sha256-Wjt+oDhRLcf3opIjUKHGN+Xrp3w2ZDms6bO4pCLvsco=&rev=b3818a46e686f24561a28eaa9fcf35e18b8d8e89
```

Information other than `nixpkgs` version (which is inaccurate due to me using Flakes) obtained by `nix-info`.

```console
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.17, NixOS, 23.05 (Stoat), 23.05.20230106.b3818a4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210826
