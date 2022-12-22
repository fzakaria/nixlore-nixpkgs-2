From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Thu, 22 Dec 2022 08:53:23 +0000
Message-ID: <207108.c1362573808@nixpkgs.nixlore.dev>
In-Reply-To: <207108@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#issuecomment-1362573808
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestion, @lovesegfault! I've moved the code into an independent repo here: https://github.com/ners/nix-monitored
There I've also proceeded to fix the issue that @roosemberth reported, thanks!
I've invited you as an admin collaborator, so please move it to nix-community if you'd like.

I've also copied the nix build to the repo to make it useable by itself. But now I'd not like to have to duplicate the nontrivial Nix here. Something like this could work, but it makes the build opaque to reviewers:

```nix
{ fetchFromGitHub
, callPackage
}:

let
  src = fetchFromGitHub {
    owner = "ners";
    repo = "nix-monitored";
    rev = "58a7a5079618731625ea97008adeedf4aeaf3106";
    hash = "sha256-owhUujC7zLQ4Nz86ZKHP2OUP6mE1jPhZzVjh6Um/Sck=";
  };
in
callPackage src { }
```

What do you think?
