From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Godot 4 Export Template
Date: Sun, 05 Mar 2023 04:21:09 +0000
Message-ID: <219635.c1454985992@nixpkgs.nixlore.dev>
In-Reply-To: <219635@nixpkgs.nixlore.dev>
References: <219635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219635#issuecomment-1454985992
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think just doing this should be enough.
```nix
{ godot, lib }:

# https://docs.godotengine.org/en/stable/development/compiling/compiling_for_x11.html#building-export-templates
godot.overrideAttrs (oldAttrs: rec {
  pname = "godot_4_export_templates";
  sconsFlags = "platform=linuxbsd target=template_debug arch=x86_64";
  installPhase = ''
    # The godot export command expects the export templates at
    mkdir -p "$out/share/godot/templates/${oldAttrs.version}.stable"
    cp bin/godot.x11.opt.64 $out/share/godot/templates/${oldAttrs.version}.stable/linux_x11_64_release
  '';
  outputs = [ "out" ];
  meta.description = "Free and Open Source 2D and 3D game engine (export templates)";
})
```

I wonder how to customize the `arch` flag though, like detecting the architecture in nix.
CC: @Twey @shiryel
