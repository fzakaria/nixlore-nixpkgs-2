From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] .NET Global Tools
Date: Thu, 03 Aug 2023 20:45:39 +0000
Message-ID: <235041.c1664626355@nixpkgs.nixlore.dev>
In-Reply-To: <235041@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041#issuecomment-1664626355
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After testing out my proof of concept, it turns out the `$out/dotnet` cannot be wrapped, as that would rename the file to `.dotnet-wrapped` leading to this error:
```
A fatal error was encountered. Cannot execute dotnet when renamed to .dotnet-wrapped.
```

I don't actually know why the combined package needs to be wrapped, as it only adds some libs (`"${dotnet-sdk.icu}/lib"`) to `LD_LIBRARY_PATH`. ([link](https://github.com/NixOS/nixpkgs/blob/0271120180bfabe01bad1dc4163102e9204ea878/pkgs/development/compilers/dotnet/combine-packages.nix#L28))

After removing the wrapping, it looks like it's working with combined packages too. (But that probably broke some packages, might need to look into that).
Link to my fixed proof-of-concept: [link](https://github.com/TomaSajt/nixpkgs/commit/8f4cb0ad09830d8df7147bbfe19e38c1be2924ad)

I found several instances in Nixpkgs, where dotnet apps manually include `icu` in the library path, I don't see why it was included only in the combined package if it's that important.
