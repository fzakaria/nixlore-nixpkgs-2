From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp can't find libhostfxr.so
Date: Mon, 25 Apr 2022 17:22:08 +0000
Message-ID: <166543.c1108841516@nixpkgs.nixlore.dev>
In-Reply-To: <166543@nixpkgs.nixlore.dev>
References: <166543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166543#issuecomment-1108841516
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some investigation, the issue with System.Config.ConfigurationManager in upstream repo was fixed by https://github.com/OmniSharp/omnisharp-roslyn/pull/2359

This was fixed by removing the problematic dll during build, causing omnisharp-roslyn to find the dll in dotnet sdk folder, and bind properly. But since it was added to the build.cake file, which nix build doesn't use, the fix did not carry over to nixpkgs.

The simple solution is to add a manual removal of dlls to the `installPhase`, mimicking the hack upstream. This causes omnisharp to work again on my machine:

```nix
  omnisharp-roslyn = super.omnisharp-roslyn.overrideAttrs (old: rec {
    installPhase = ''
      mkdir -p $out/bin
      cp -r bin/Release/OmniSharp.Stdio.Driver/net6.0 $out/src

      # Delete files to mimick hacks in https://github.com/OmniSharp/omnisharp-roslyn/blob/bdc14ca/build.cake#L594
      rm $out/src/NuGet.*.dll
      rm $out/src/System.Configuration.ConfigurationManager.dll

      makeWrapper $out/src/OmniSharp $out/bin/omnisharp \
        --prefix DOTNET_ROOT : ${super.dotnet-sdk} \
        --suffix PATH : ${super.dotnet-sdk}/bin
    '';
  });
```

I'm going to try adding the above fix in a PR to nixpkgs.
