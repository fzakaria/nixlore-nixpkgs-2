From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: `buildFlags` is still required in some cases that are not `ldflags` or `tags`
Date: Sat, 01 Jan 2022 20:08:34 +0000
Message-ID: <152812.c1003610501@nixpkgs.nixlore.dev>
In-Reply-To: <152812@nixpkgs.nixlore.dev>
References: <152812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152812#issuecomment-1003610501
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DataDog/temporalite doesn't have a `vendor` directory checked into the repo so it needs to be provided by setting the `vendorSha256`.

```nix
{ fetchFromGitHub
, lib
, buildGo117Module
}:

buildGo117Module rec {
  pname = "temporalite";
  version = "1.14.1";

  src = fetchFromGitHub {
    owner = "DataDog";
    repo = pname;
    rev = "583fa90e84e6730c85add1ad781b52ba5caf9342";
    sha256 = "sha256-JuaE+KCQV1Os7qk4ZyO8g45Qn7Q3BMtsAPTOVYAxVKQ=";
  };

  subPackages = [ "cmd/temporalite" ];

  vendorSha256 = "sha256-yR5Doasf41P86flsXCoY0kukC0YSXUFKFjkMJMoQ/i0=";

  doCheck = false;
}
```
