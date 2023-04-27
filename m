From: "FabianPonce" <FabianPonce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Thu, 27 Apr 2023 16:24:12 +0000
Message-ID: <223593.c1525993837@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1525993837
X-GitHub-Login: FabianPonce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very excited to use this, but looks like there might be an issue on Darwin. As near as I can tell, mainProgram is unset on that variation for the main app.

```
building the system configuration...
error: attribute 'mainProgram' missing

       at /nix/store/frwwhcr6zd09vgszx4z479pd39igrldc-source/pkgs/applications/editors/jetbrains/plugins/default.nix:79:15:

           78|     stdenv.mkDerivation rec {
           79|       pname = meta.mainProgram + "-with-plugins";
             |               ^
           80|       version = ide.version;
(use '--show-trace' to show detailed location information)
```

I found that while overriding `meta.mainProgram` to `idea-ultimate` was sufficient to move past that, it looks like the plugin is built based on that path, which for Mac is wrong.

See below:
```
building '/nix/store/z59fikm80z8clmwc0cicp11iqb5spkb8-idea-ultimate-with-plugins-2023.1.drv'...
unpacking sources
unpacking source archive /nix/store/ywzmxcdq7sq5344l51m0fsdzfs463djk-idea-ultimate-2023.1
source root is idea-ultimate-2023.1
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
ln: failed to access '/nix/store/bfdh8krz4kinn16dkgbam5v15ymd7yfy-idea-ultimate-with-plugins-2023.1/idea-ultimate/plugins/': No such file or directory
error: builder for '/nix/store/z59fikm80z8clmwc0cicp11iqb5spkb8-idea-ultimate-with-plugins-2023.1.drv' failed with exit code 1;
       last 9 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/ywzmxcdq7sq5344l51m0fsdzfs463djk-idea-ultimate-2023.1
       > source root is idea-ultimate-2023.1
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > no configure script, doing nothing
       > building
       > ln: failed to access '/nix/store/bfdh8krz4kinn16dkgbam5v15ymd7yfy-idea-ultimate-with-plugins-2023.1/idea-ultimate/plugins/': No such file or directory
       For full logs, run 'nix log /nix/store/z59fikm80z8clmwc0cicp11iqb5spkb8-idea-ultimate-with-plugins-2023.1.drv'.
error: 1 dependencies of derivation '/nix/store/dyizi8ifwan9zyzqnnbfryplfmfwi37i-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r164k374av4lr8nnsn1zzi9ilzr0h5f4-darwin-system-23.05pre476152.2362848adf8+darwin4.0000000.drv' failed to build
```

I have no idea what I'm doing but I'm guessing you need some other metadata value for darwin in place of `meta.mainProgram` here: https://github.com/NixOS/nixpkgs/pull/223593/files#diff-6e224a37e2ae214200713075e7ad9790e8f693be60ccb854ba106a7a8b44037aR94

In my case, it'd be `Applications/IntelliJ\ IDEA.app/Contents/` as the appropriate prefix to the `plugins/` directory.

I also had to set `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` since the `autoPatchelfHook` input is loaded even in the case of when its unneeded.

Hope this helps!
