From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formula: init at 2.0
Date: Thu, 10 Feb 2022 23:17:09 +0000
Message-ID: <157626.c1035631150@nixpkgs.nixlore.dev>
In-Reply-To: <157626@nixpkgs.nixlore.dev>
References: <157626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157626#issuecomment-1035631150
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While reviewing i found a bit of a cleaner way to do this, using a function from `buildDotnetModule`:
```nix
runtimeDeps = [ z3 ];

postFixup = if stdenv.isLinux then ''
  mv $out/bin/CommandLine $out/bin/formula
'' else stdenv.isDarwin ''
  # For some reason the native executable doesnt get installed on darwin
  makeWrapperArgs+=(
    --add-flags "$out/lib/formula-dotnet/CommandLine.dll"
    --prefix DYLD_LIBRARY_PATH : $out/lib/formula-dotnet/runtimes/macos/native
  )
  _wrapDotnetProgram "${dotnetCorePackages.runtime_5_0}/bin/dotnet"
'';
```
This way we generate a wrapper exactly like `buildDotnetModule` does, which is nice because then we can use `runtimeDeps` to add `z3` to `LD_LIBRARY_PATH` like you said we need. I quite like this behaviour, so I'm renaming it to sound less internal with https://github.com/NixOS/nixpkgs/pull/155257.

Note that this only works in `postFixup`, since the function gets set in `preFixup`. On Linux the wrapper only gets installed in `preFixup` as well, and we need to rename it for consistency. It uses the native executable there which gets automatically installed, instead of having to use the cross platform dll. 

Does the executable not get installed on both x86_64-darwin and aarch64-darwin? We should only create a wrapper on the platforms that need it.
