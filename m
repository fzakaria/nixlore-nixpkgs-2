From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Thu, 18 Jan 2024 13:37:54 +0000
Message-ID: <179136.c1898496798@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-1898496798
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you should be able to run fetch-deps when nugetDeps is set to null.

This didn't work for me. I had to set it to an empty string to allow building of `fetch-deps`

> I've also updated docs to hopefully make it more clear on how to generate the deps.nix file.

From what I can tell, just building `passthru.fetch-deps` doesn't actually generate the file. You must run the script output by that build. Unfortunately, when using this with a flake you can't just run `nix build .#default.passthru.fetch-deps`, since this script isn't created with a `bin` directory.

```
─❯ nix run .#default.passthru.fetch-deps
error: unable to execute '/nix/store/symykq80h3f5mca5bd4158w1r6wbcr4f-fetch-fsharpplay-deps/bin/fetch-fsharpplay-deps': Not a directory
```

So instead you need to run the following to generate the deps.nix file.

```
nix build .#default.passthru.fetch-deps
./result deps.nix
```

I don't understand `nuget-to-nix` but maybe that's because I'm not experienced with dotnet at all...

```
─❯ nix run nixpkgs#nuget-to-nix -- .
{ fetchNuGet }: [

```
