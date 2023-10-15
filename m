From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cooklang-chef
Date: Sun, 15 Oct 2023 18:10:20 +0000
Message-ID: <260025.c1763464406@nixpkgs.nixlore.dev>
In-Reply-To: <260025@nixpkgs.nixlore.dev>
References: <260025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260025#issuecomment-1763464406
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your efforts in packaging cooklang-chef for Nixpkgs; I genuinely appreciate it. Your existing code for the Rust part looks promising so far. You're absolutely correct that the Nix build is sandboxed, which means it can't fetch Node packages. When it comes to building packages based on Node.js, there's a function called `buildNpmPackage` that can be of help (see [here](https://nixos.org/manual/nixpkgs/unstable/#javascript-tool-specific)). You can use this function to build the GUI part and then incorporate it into the Rust build.

I'm no expert in combining Rust and Node in Nixpkgs either, but here are some examples of Rust packages in Nixpkgs that also package a Node.js-based GUI:

- [Activitywatch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/activitywatch/default.nix)
- [Bitwarden](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/bitwarden/default.nix)
- [Moonfire-NVR](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/moonfire-nvr/default.nix)
- [Windmill](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/windmill/default.nix)

These examples might provide you with some guidance on how to proceed.
