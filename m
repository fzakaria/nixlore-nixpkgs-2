From: "deemp" <deemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions: add 40K VSCode extensions
Date: Wed, 08 Feb 2023 15:59:08 +0000
Message-ID: <208456.c1422850850@nixpkgs.nixlore.dev>
In-Reply-To: <208456@nixpkgs.nixlore.dev>
References: <208456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208456#issuecomment-1422850850
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prashantvc , sorry to bother you about [nix-vscode-extensions](https://github.com/nix-community/nix-vscode-extensions) again. A quick reminder. This is a Nix flake that allows Nix users to get the extensions from Open VSX and VS Marketplace and use them in per-project VSCode setups.

In our flake, we only provide the information about extensions, not the files. Here's what we record about an extension: 

```json
{
    "lastUpdated": "2023-01-27T00:13:45.76Z",
    "name": "c0-lsp",
    "publisher": "15122staff",
    "sha256": "sha256-F2/YK4fntexO7uactN1/nzkJ6CQ8TMzbFKml+plUU/c=",
    "url": "https://15122staff.gallery.vsassets.io/_apis/public/gallery/publisher/15122staff/extension/c0-lsp/2.4.0/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage",
    "version": "2.4.0"
}
```

When a user of our flake wants to get an extension, `nix` usually requests the Marketplace API via such a URL. For our flake, we stated in the [README](https://github.com/nix-community/nix-vscode-extensions#note) that users should not abuse this flake.

Am I correct that in this scenario, users of our flake are permitted to call the Markeplace API via `nix`?
