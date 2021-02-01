From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 01 Feb 2021 13:49:37 +0000
Message-ID: <100655.c770870273@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-770870273
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Testing instructions

Again, you will need nix flakes.

1. Build your NixOS system from [my repo, branch `steamrt-v2`](https://github.com/LuigiPiucco/nixpkgs/tree/steamrt-v2) (it will probably take very long);
2. Build steam-runtime-tools with
    ```sh
        nix build 'gitlab:luigipiucco/steam-runtime-tools/nixos-v2-buildable' -o steam-runtime-tools
    ```
3. Build libcapsule 64 bit with
    ```sh
        nix build 'gitlab:luigipiucco/libcapsule/nixos-buildable' -o libcapsule64
    ```
4. Build libcapsule 32 bit with
    ```sh
        nix build 'gitlab:luigipiucco/libcapsule/nixos-buildable#defaultPackage.i686-linux' -o libcapsule32
    ```
5. Copy the contents of the result folders (`steam-runtime-tools`, `libcapsule64`, `libcapsule32`, if you used the commands verbatim) into `~/.steam/root/steamapps/SteamLinuxRuntime_soldier/pressure-vessel`;
6. Open steam and test a few games. Preferably, at least one of each architecture and, if available, VR games as well. Those broke last time, maybe they will this one too.
