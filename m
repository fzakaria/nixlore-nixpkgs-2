From: "DJStompZone" <DJStompZone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python Package Request: Disnake
Date: Wed, 29 Jun 2022 15:22:15 +0000
Message-ID: <178427.c1170117235@nixpkgs.nixlore.dev>
In-Reply-To: <178427@nixpkgs.nixlore.dev>
References: <178427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178427#issuecomment-1170117235
X-GitHub-Login: DJStompZone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should be able to copy the expression for nextcord.

Well, I've never done one of these before so I'm still a bit fuzzy. Disnake doesn't depend on libopus or ffmpeg, I think the only external dependency is aiohttp. So I mean, would it just be something like... ?
```nix
{ lib
, stdenv
, buildPythonPackage
, pythonOlder
, fetchFromGitHub
, substituteAll
, aiohttp
, aiodns
, brotli
, cchardet
, orjson
, pynacl
}:

buildPythonPackage rec {
  pname = "disnake";
  version = "2.5.1";

  format = "setuptools";

  disabled = pythonOlder "3.8";

  src = fetchFromGitHub {
    owner = "DisnakeDev";
    repo = "disnake";
    rev = version;
    hash = "sha256-e6eb72352b446621d65ff2923792f04a2bb3ad3d1d5ad137082a941e53bf8a53";
  }; # idk if I did this part right, I downloaded the tar.gz for the latest version and did `shasum -a 256`

# Not really sure on this one, do I leave it blank? Delete it?
  patches = [ ];

# Honestly have no idea what this is for exactly
  propagatedBuildInputs = [
    aiodns
    aiohttp
    brotli
    cchardet
    orjson
    pynacl
  ];

  # upstream has no tests
  doCheck = false;

  pythonImportsCheck = [
    "disnake"
    "disnake.ext.commands"
    "disnake.ext.tasks"
  ];

  meta = with lib; {
    description = "Disnake is an intuitive API wrapper for Discord written in Python";
    homepage = "https://github.com/DisnakeDev/disnake";
    license = licenses.mit;
    maintainers = with maintainers; [ djstompzone ];
  };
}
```
