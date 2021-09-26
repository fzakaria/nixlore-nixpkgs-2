From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add shopt inherit_errexit
Date: Sun, 26 Sep 2021 12:35:01 +0000
Message-ID: <139508.c927299018@nixpkgs.nixlore.dev>
In-Reply-To: <139508@nixpkgs.nixlore.dev>
References: <139508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139508#issuecomment-927299018
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following code snippet in standard library trigger a failure with `failglob`
```
    for f in "${!outputDev}"/{lib,share}/pkgconfig/*.pc; do
        echo "Patching '$f' includedir to output ${!outputInclude}"
        sed -i "/^includedir=/s,=\${prefix},=${!outputInclude}," "$f"
    done
```
it is a little surprising to me that stdenv includes a failglob. As fas as I know it means that the pattern with the * will be used as the variable.
The fact that people want to match files optionaly could be solved in the following way
```
    for dir in "${!outputDev}"/{lib,share}/pkgconfig; do
       ! [ -d $dir ] && continue
       for f in "$dir"/*.pc; do
          echo "Patching '$f' includedir to output ${!outputInclude}"
          sed -i "/^includedir=/s,=\${prefix},=${!outputInclude}," "$f"
       done 
    done
```

Not really sure it's an improvement over the status quo. I'll give this some more thoughts and will try again later.
