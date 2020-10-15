From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: init sass clubhouse-cli makam inliner undollar (combine several PRs)
Date: Thu, 15 Oct 2020 20:58:20 +0000
Message-ID: <100606.c709586422@nixpkgs.nixlore.dev>
In-Reply-To: <100606@nixpkgs.nixlore.dev>
References: <100606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100606#issuecomment-709586422
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building all packages on my Macbook and `makam` fails with `attribute 'glibc' is missing. Comes from

```nix
{
    makam =  super.makam.override {
      buildInputs = [ pkgs.nodejs pkgs.makeWrapper ];
      postFixup = ''
        wrapProgram "$out/bin/makam" --prefix PATH : ${stdenv.lib.makeBinPath [ pkgs.nodejs ]}
        patchelf --set-interpreter ${stdenv.glibc}/lib/ld-linux-x86-64.so.2 "$out/lib/node_modules/makam/makam-bin-linux64"
      '';
    };
}
```

I'll have to look into the proper Darwin replacement for `glibc`.

A quick glance at how all of this works tells me that I can't just replace `glibc` with some Darwin replacement I guess, since the `ld-linux..` obviously won't exist. Maybe someone else knows how this is typically handled? I'm pretty clueless when it comes to shared object files :( 

Other options:

- Mark as broken on Darwin
- [Compile the binary from source](https://www.npmjs.com/package/makam?activeTab=readme#install-through-opam)

Will continue tomorrow
