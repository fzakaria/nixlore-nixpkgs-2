From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: writers.writePython3: created script fails to run on MacOS
Date: Thu, 23 Jul 2020 08:40:51 +0000
Message-ID: <93609.c662888011@nixpkgs.nixlore.dev>
In-Reply-To: <93609@nixpkgs.nixlore.dev>
References: <93609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93609#issuecomment-662888011
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is the fix I'd go for:
```nix
{
  interpreter =
    if libraries == []
    then "${super.python3}/bin/python"
    else if super.stdenv.isDarwin
      then "${self.bash}/bin/bash ${py}/bin/python"
      else "${py}/bin/python"
  ;
}
```
