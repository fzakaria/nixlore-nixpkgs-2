From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Mon, 24 May 2021 07:23:24 +0000
Message-ID: <121583.c846827658@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-846827658
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
It would be preferable to merge #113280 first and I'll then integrate with it.

1. `update_installed_exts.sh`
    *   #113280 changes the way argument lists are processed.
    *   This pr changes the way extensions are fetched. 
    *   The script needs integration.
2.  Documentation
    *   #113280 adds the documentation about VSCode and extensions.
    *   The changes in this PR needs to be documented, and the sha256 values of the examples need to be changed.
    *   Extra stuff to document will include:
        *   Sources of extensions (Open VSX Registry / official Marketplace)
        *   Two new prefetch scripts for extensions (`nix-prefetch-openvsx` and `nix-prefetch-vscode-mktplc`)

3.  Backward compatibility
    *   #113280 is ~~totally backward compatible~~ backward incompatible on the update script, and user-defined extensions won't be influenced.
    *   This PR changes the default source of the extensions, and may affect the sha256 values of the extensions locally fetched by users.
