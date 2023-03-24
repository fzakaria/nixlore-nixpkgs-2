From: "aquinary" <aquinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caja-with-extensions doesn't install .desktop files into $XDG_DATA_DIRS
Date: Fri, 24 Mar 2023 13:42:24 +0000
Message-ID: <176089.c1482820928@nixpkgs.nixlore.dev>
In-Reply-To: <176089@nixpkgs.nixlore.dev>
References: <176089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176089#issuecomment-1482820928
X-GitHub-Login: aquinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aquinary I've installed `mate.caja` and `mate.caja-extensions` instead, although it seems that not all extensions are working.

I just changed the package a caja-extensions: 
```
postInstall = ''
     mkdir -p $out/share/applications

    for file in `find $caja/share/ -type f -name "*"`
    do
      pathToFile=$(echo $file | awk -F "/" 'OFS = "/" {$2=$3=$4=""; print substr($0, 5)}')
      pathToDir=$(echo $pathToFile | awk -F "/" 'OFS = "/" {$NF=""; print $0}')
      
      mkdir -p $out/$pathToDir

      cat $caja/$pathToFile > $out/$pathToFile
      sed -i "s|$caja|$out|gi" "$out/$pathToFile"
    done
  '';
  ```
By default /usr/share/applications/caja.desktop contains a link to caja (without extensions). The script above goes through all the files and changes all occurrences from caja to caja-extensions. And it works great
And if I put mate.caja and mate.caja-extensions together, then only regular caja works, without extensions
