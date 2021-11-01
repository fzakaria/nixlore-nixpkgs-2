From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceportal: init at 2021-11-15
Date: Mon, 01 Nov 2021 16:16:23 +0000
Message-ID: <144131.c956374232@nixpkgs.nixlore.dev>
In-Reply-To: <144131@nixpkgs.nixlore.dev>
References: <144131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144131#issuecomment-956374232
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a program that uses go modules so `buildGoModule` is better for this.

Also the `go.mod` for the project needs a `go mod tidy` but `buildGoModule` isn't affected by this.

I'd also argue that this should be called `iceportal-cli` since the binary is called that rather than just `iceportal`


```
{ lib, buildGoModule, fetchFromGitHub }:

buildGoModule rec {
  pname = "iceportal";
  version = "2021-11-1";

  src = fetchFromGitHub {
    owner = "craftamap";
    repo = "${pname}-api";
    rev = "b74f39c6c8e34d913740150fa074077d05e98f75";
    sha256 = "sha256-9+g7q1TMbuIpiAZiZmisiU8rTvzPEWv9/A/IddfYRqY=";
  };
  vendorSha256 = "sha256-XoWD2Vdh8Vjj0iY7cWebEuN2NdZWTAAd1EOnvhruklY=";

  ldflags = [ "-s" "-w" ];

  meta = with lib; {
    description = "client to interact with the REST API of iceportal.de";
    longDescription = ''
      iceportal-api is a Golang client implementation to interact with the REST
      API of iceportal.de when connected to the WiFi-Network offered in German
      ICE Trains.
    '';
    homepage = "https://github.com/craftamap/iceportal-api";
    maintainers = [ maintainers.matthiasbeyer ];
    license = licenses.mit;
  };
}
```
