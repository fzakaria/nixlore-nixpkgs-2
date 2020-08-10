From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] molotov: init at 4.2.2
Date: Mon, 10 Aug 2020 21:55:09 +0000
Message-ID: <92884.r464611320@nixpkgs.nixlore.dev>
In-Reply-To: <92884@nixpkgs.nixlore.dev>
References: <92884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92884#pullrequestreview-464611320
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are the desktop icons set up right with this way?  

https://github.com/NixOS/nixpkgs/pull/95116/files#diff-d1a400d53589e8ce54a2e73b92151e33R17-R25 
```nix
  extraInstallCommands = ''
    mv $out/bin/${name} $out/bin/${pname}
    install -m 444 -D \
      ${appimageContents}/${pname}.desktop \
      $out/share/applications/${pname}.desktop
    substituteInPlace $out/share/applications/${pname}.desktop \
      --replace 'Exec=AppRun' 'Exec=${pname}'
    cp -r ${appimageContents}/usr/share/icons $out/share
  '';
```
