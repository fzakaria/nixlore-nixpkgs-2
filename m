From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter vendorHashes are nondeterministic
Date: Thu, 13 Apr 2023 02:50:32 +0000
Message-ID: <211606.c1506254665@nixpkgs.nixlore.dev>
In-Reply-To: <211606@nixpkgs.nixlore.dev>
References: <211606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211606#issuecomment-1506254665
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a small abstraction over `fetchgit` to make it a little easier for users. E.g.:

```nix
mkFlutterApp {
  gitHashes = {
    my_package = {
      rev = "...";
      hash = "...";
    };
  };
}
```

```nix
{ src, gitHashes, ... }@args:
{ stdenv, fromYAML, fetchGit }:
let
  pubspec = fromYAML (builtins.readFile (src + /pubspec.yaml));
  gitSrcs = builtins.mapAttrs (name: location: fetchGit {
      repo = location.url;
      rev = if gitHashes.${name} ? rev  then gitHashes.${name}.rev else location.rev;
      hash = gitHashes.${name}.hash;
  } (pubspec.dependencies // pubspec.dev_dependencies));
in
stdenv.mkDerivation {
  # ...
} // args
```

Although it seems that there's no trivial way to actually parse YAML in Nix, so maybe not.
