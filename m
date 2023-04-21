From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vscode-extensions.live-preview
Date: Fri, 21 Apr 2023 00:33:58 +0000
Message-ID: <227105.c1517096696@nixpkgs.nixlore.dev>
In-Reply-To: <227105@nixpkgs.nixlore.dev>
References: <227105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227105#issuecomment-1517096696
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Total beginner here, aspiring maintainer. So I tried until I hit an error:

Create a new directory for the Live Preview extension package:

```nix
nixpkgs on  master 
mkdir -p pkgs/applications/editors/vscode-extensions/live-preview
```

Create a default.nix file in the newly created directory:

```nix
$ touch pkgs/applications/editors/vscode-extensions/live-preview/default.nix
```

Edit the `default.nix`

```nix
code pkgs/applications/editors/vscode-extensions/live-preview/default.nix
```

Update the `version` and `sha256` attributes: To find the version and download URL, visit the Visual Studio Code marketplace page for the extension (http://aka.ms/live-preview) and on page (https://marketplace.visualstudio.com/items?itemName=ms-vscode.live-server) copy the most recent 14 hours ago `version` number `0.5.2023042001`. To calculate the sha256 hash, use nix-prefetch-url: 

```nix
nix-prefetch-url --unpack "https://marketplace.visualstudio.com/_apis/public/gallery/publishers/ms-vscode/vsextensions/live-server/0.5.2023042001/vspackage"
path is '/nix/store/jsjmr1sjia9zr6i1xdpdgps5kg4xq9mv-vspackage'
12zg0lmwljydzgahf6kwgcdvg9m3njss0na6rv2qy7s7y3qhldn0
```

Now how do I add the package to the `all-packages.nix`, I search the section with vscode an find this entry:

```nix
  vscode-extensions = recurseIntoAttrs (callPackage ../applications/editors/vscode/extensions { });
```

Do I add the package like this?

```nix
  inherit (callPackage ../applications/editors/vscode-extensions/live-preview { }) live-preview;
```

When saving the file with this line my Vscode shows in the corner: `stdout maxBuffer length exceeded` and there is an error when building the package.

How do I proceed with this?
