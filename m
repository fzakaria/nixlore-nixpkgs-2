From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DingTalk messenger
Date: Sun, 30 Jan 2022 23:10:05 +0000
Message-ID: <155902.c1025254721@nixpkgs.nixlore.dev>
In-Reply-To: <155902@nixpkgs.nixlore.dev>
References: <155902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155902#issuecomment-1025254721
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporarily, I use AppImage solution:
```nix
{ lib, fetchurl, appimageTools }:
let
  pname = "dingtalk";
  version = "2.1.13";
  name = "${pname}-${version}";
  src = fetchurl {
    url = "https://github.com/nashaofu/dingtalk/releases/download/v${version}/${name}-latest-x86_64.AppImage";
    sha256 = "0z1nli1f3miri3i44b725avxlp6c5pyyxlqqf80mjpkg8y8zv70c";
  };
in appimageTools.wrapType2 {
  inherit name src;
  meta = {
    description = "DingTalk desktop messaging application";
    homepage = "https://www.dingtalk.com/";
    license = lib.licenses.mit;
    platforms = [ "x86_64-linux" ];
  };
}
```
