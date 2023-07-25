From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Tue, 25 Jul 2023 08:28:15 +0000
Message-ID: <244326.c1649366098@nixpkgs.nixlore.dev>
In-Reply-To: <244326@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#issuecomment-1649366098
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After force-pushing last commit, i noticed some checks were failed.
```
ofborg-eval — This PR does not cleanly list package outputs after merging.
```
```nix
 error: attribute 'devdoc' missing

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-7/pkgs/applications/misc/rtfm/default.nix:67:20:

           66|
           67|     for file in "${gtk4.devdoc}"/share/doc/*; do
             |                    ^
           68|       ln -s "$file" "gtk-doc/$(basename "$file")"
```

It happens because `gtk4.devdoc` output depends in `x11Support` optional argument
```nix
outputs = [ "out" "dev" ] ++ lib.optionals x11Support [ "devdoc" ];
```
So, maybe i need to override `x11Support = true`?
