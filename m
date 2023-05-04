From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix KiCad on macOS
Date: Thu, 04 May 2023 17:53:00 +0000
Message-ID: <229468.rc1185332575@nixpkgs.nixlore.dev>
In-Reply-To: <229468.rc1182871819@nixpkgs.nixlore.dev>
References: <229468@nixpkgs.nixlore.dev> <229468.rc1182871819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229468#discussion_r1185332575
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/macos-disable-codesigning.patch b/pkgs/applications/science/electronics/kicad/macos-disable-codesigning.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -1057,7 +1057,7 @@ if( KICAD_BUILD_I18N )
> + endif()
> + 
> + if( APPLE )
> +-    set( KICAD_OSX_CODESIGN ON
> ++    set( KICAD_OSX_CODESIGN OFF

Unfortunately I don't think I have the bandwidth or the context to make an MR for this in upstream. I'm also not sure they'd be amenable to a change like this (wanting to disable explicit codesigning on macOS because you have a compiler wrapper that handles it for you isn't necessarily unique to nixpkgs but it definitely seems like a niche use case).

FWIW I think this is actually the least worrisome of the three patches (from a maintenance perspective) but if you'd prefer I can try to add `codesign` as a dep and let the KiCad build re-sign the binaries (they pass `--force` so the re-signing part should be okay but I'm not sure that `codesign`'s `sigtool` is capable of signing `.app` bundles) in lieu of the patch.
