From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iosevka-comfy no longer builds after upgrade to 0.3.1
Date: Mon, 08 Aug 2022 07:56:54 +0000
Message-ID: <185633.c1207791394@nixpkgs.nixlore.dev>
In-Reply-To: <185633@nixpkgs.nixlore.dev>
References: <185633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185633#issuecomment-1207791394
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anybody who wants to have a quick workaround for this, wherever you use `iosevka-comfy` place a "let" block before that like so:

```nix
let
  # until https://github.com/NixOS/nixpkgs/issues/185633 is fixed
  iosevka-comfy = (import (pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "0d440c18119406feb8a32cd5ec2ff0b83fc9104b";
    sha256 = "sha256-Fw6zRNBonu9wwVSQ0Cj9zHliw6yChMQPf3GPQFJZ4us=";
  }) { }).iosevka-comfy;
in
# ...
```
