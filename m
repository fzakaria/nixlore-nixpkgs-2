From: "kulabun" <kulabun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions: update_installed_exts.sh generates invalid hashes
Date: Wed, 26 Oct 2022 05:12:20 +0000
Message-ID: <197682.c1291510434@nixpkgs.nixlore.dev>
In-Reply-To: <197682@nixpkgs.nixlore.dev>
References: <197682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197682#issuecomment-1291510434
X-GitHub-Login: kulabun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's not a bug in a script. The [url](https://github.com/NixOS/nixpkgs/blob/dc111d84f0745c720cc27a0295d46fb03e69ba75/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix#L6) used just return non-consistent results. I guess if I just keep retrying updates, eventually all the updates get the same versions they received during hash generation.
```
> for i in $(seq 10); do 
  wget https://rust-lang.gallery.vsassets.io/_apis/public/gallery/publisher/rust-lang/extension/rust-analyzer/0.4.1260/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
done

> nix-hash --flat --base32 --type sha256 Microsoft.VisualStudio.Services.VSIXPackage*                                                                                    
166i5j2qgnhnci6ngwlh7ry4vs138b0xaa7rvgix2xhh962656yj
166i5j2qgnhnci6ngwlh7ry4vs138b0xaa7rvgix2xhh962656yj
0qb9pbb6vx062yh578pkgbga2qkm3h5799n22fjkzwmkxfvrx977
166i5j2qgnhnci6ngwlh7ry4vs138b0xaa7rvgix2xhh962656yj
166i5j2qgnhnci6ngwlh7ry4vs138b0xaa7rvgix2xhh962656yj
0qb9pbb6vx062yh578pkgbga2qkm3h5799n22fjkzwmkxfvrx977
166i5j2qgnhnci6ngwlh7ry4vs138b0xaa7rvgix2xhh962656yj
0qb9pbb6vx062yh578pkgbga2qkm3h5799n22fjkzwmkxfvrx977
166i5j2qgnhnci6ngwlh7ry4vs138b0xaa7rvgix2xhh962656yj
0qb9pbb6vx062yh578pkgbga2qkm3h5799n22fjkzwmkxfvrx977
```

Though, if I use a URL extracted from a website, the result is expected.
```
> for i in $(seq 10); 
  do wget https://rust-lang.gallerycdn.vsassets.io/extensions/rust-lang/rust-analyzer/0.4.1260/1666745150870/Microsoft.VisualStudio.Services.VSIXPackage                         
done

> nix-hash --flat --base32 --type sha256 Microsoft.VisualStudio.Services.VSIXPackage*                                                                                    
0c62ww08ayl6k9zg73lgvs8kzgp0vbq5zinplkbnsmvpmv04xvpw
0c62ww08ayl6k9zg73lgvs8kzgp0vbq5zinplkbnsmvpmv04xvpw
0c62ww08ayl6k9zg73lgvs8kzgp0vbq5zinplkbnsmvpmv04xvpw
0c62ww08ayl6k9zg73lgvs8kzgp0vbq5zinplkbnsmvpmv04xvpw
0c62ww08ayl6k9zg73lgvs8kzgp0vbq5zinplkbnsmvpmv04xvpw
0c62ww08ayl6k9zg73lgvs8kzgp0vbq5zinplkbnsmvpmv04xvpw
0c62ww08ayl6k9zg73lgvs8kzgp0vbq5zinplkbnsmvpmv04xvpw
0c62ww08ayl6k9zg73lgvs8kzgp0vbq5zinplkbnsmvpmv04xvpw
0c62ww08ayl6k9zg73lgvs8kzgp0vbq5zinplkbnsmvpmv04xvpw
0c62ww08ayl6k9zg73lgvs8kzgp0vbq5zinplkbnsmvpmv04xvpw
```

The URL I used in the first experiment is the one I received from derivation `/nix/store/hv4gg0v6l311a701zigbawim0fgvvc2d-rust-lang-rust-analyzer.zip.drv`.
```
warning: Git tree '/home/konstantin/nixconf' is dirty
building the system configuration...
warning: Git tree '/home/konstantin/nixconf' is dirty
error: hash mismatch in fixed-output derivation '/nix/store/hv4gg0v6l311a701zigbawim0fgvvc2d-rust-lang-rust-analyzer.zip.drv':
         specified: sha256-Qsgq8Cpc6pTlXFnJtxxqTgjjNS4dmAXyP9wXSMKEYTM=
            got:    sha256-0ptihEkQdtHj2/ko1cFCI+hNfD6Q8mdNZBbah4Us0Zg=
error: 1 dependencies of derivation '/nix/store/727mbyi04qbz1r3d9w64gbv9qi5m33ka-vscode-extension-rust-lang-rust-analyzer-0.4.1260.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ynxi9rldm5klbkz966ly68x1w1l4x9rk-vscode-extensions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/knm3bfv6i078kf35jhy7vm1sch9l4ar7-vscode-with-extensions-1.69.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k111khii632xdah9psg6yrjwsffrr54k-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/75yqndz153zmz2j4z5i519gg2h357yyp-vscode-with-extensions-1.69.2-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4spf4pwa0m9f5l7brhiwdxj3qmm162xl-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bpjf7lp1z438ldny4444bm5hbg6gf8f6-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/48v2i7dcwx244ayscb0vaygxcs5x838a-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nv8pqcgak76gfjdf27qzf77dv62q4n5n-nixos-system-konstantin-desktop-22.05.20221023.471d921.drv' failed to build
```

```
> cat /nix/store/hv4gg0v6l311a701zigbawim0fgvvc2d-rust-lang-rust-analyzer.zip.drv          
Derive([("out","/nix/store/fjy6wb7pzxawy5grn3id767cnh1dmiis-rust-lang-rust-analyzer.zip","sha256","42c82af02a5cea94e55c59c9b71c6a4e08e3352e1d9805f23fdc1748c2846133")],[("/nix/store/25v14drl573yalys9kdc4c1m8kz5fmvd-bash-5.1-p16.drv",["out"]),("/nix/store/8m2x8d26gx9ghjfb6jd7zz30c6wclq40-curl-7.83.1.drv",["dev"]),("/nix/store/xzmr17csmjpmf2p0m2rp6zd8wdd4dxlz-mirrors-list.drv",["out"]),("/nix/store/ykv69zk4y8dj1ajxrfh2xf17gfqn294x-stdenv-linux.drv",["out"])],["/nix/store/720ikgx7yaapyb8hvi8lkicjqwzcx3xr-builder.sh"],"x86_64-linux","/nix/store/9zm6br2ri10a0b71dll2wrim5bnhg6b6-bash-5.1-p16/bin/bash",["-e","/nix/store/720ikgx7yaapyb8hvi8lkicjqwzcx3xr-builder.sh"],[("SSL_CERT_FILE","/no-cert-file.crt"),("buildInputs",""),("builder","/nix/store/9zm6br2ri10a0b71dll2wrim5bnhg6b6-bash-5.1-p16/bin/bash"),("configureFlags",""),("curlOpts",""),("depsBuildBuild",""),("depsBuildBuildPropagated",""),("depsBuildTarget",""),("depsBuildTargetPropagated",""),("depsHostHost",""),("depsHostHostPropagated",""),("depsTargetTarget",""),("depsTargetTargetPropagated",""),("doCheck",""),("doInstallCheck",""),("downloadToTemp",""),("executable",""),("impureEnvVars","http_proxy https_proxy ftp_proxy all_proxy no_proxy NIX_CURL_FLAGS NIX_HASHED_MIRRORS NIX_CONNECT_TIMEOUT NIX_MIRRORS_alsa NIX_MIRRORS_apache NIX_MIRRORS_bioc NIX_MIRRORS_bitlbee NIX_MIRRORS_centos NIX_MIRRORS_cpan NIX_MIRRORS_debian NIX_MIRRORS_fedora NIX_MIRRORS_gcc NIX_MIRRORS_gentoo NIX_MIRRORS_gnome NIX_MIRRORS_gnu NIX_MIRRORS_gnupg NIX_MIRRORS_hackage NIX_MIRRORS_hashedMirrors NIX_MIRRORS_ibiblioPubLinux NIX_MIRRORS_imagemagick NIX_MIRRORS_kde NIX_MIRRORS_kernel NIX_MIRRORS_luarocks NIX_MIRRORS_maven NIX_MIRRORS_mozilla NIX_MIRRORS_mysql NIX_MIRRORS_openbsd NIX_MIRRORS_opensuse NIX_MIRRORS_osdn NIX_MIRRORS_postgresql NIX_MIRRORS_pypi NIX_MIRRORS_qt NIX_MIRRORS_roy NIX_MIRRORS_sageupstream NIX_MIRRORS_samba NIX_MIRRORS_savannah NIX_MIRRORS_sourceforge NIX_MIRRORS_steamrt NIX_MIRRORS_tcsh NIX_MIRRORS_testpypi NIX_MIRRORS_ubuntu NIX_MIRRORS_xfce NIX_MIRRORS_xorg"),("mirrorsFile","/nix/store/kpy64rkpq32sc9c39lc8yqwcb5gdyx22-mirrors-list"),("name","rust-lang-rust-analyzer.zip"),("nativeBuildInputs","/nix/store/6ddzfbih16zb596rpkg9aw2yhnkhn6m5-curl-7.83.1-dev"),("nixpkgsVersion","22.05"),("out","/nix/store/fjy6wb7pzxawy5grn3id767cnh1dmiis-rust-lang-rust-analyzer.zip"),("outputHash","0cv1hk14h5yw7zr0b60x5qsy622fd8fbgjarbkjr9sjw5bq2mj22"),("outputHashAlgo","sha256"),("outputHashMode","flat"),("outputs","out"),("patches",""),("postFetch",""),("preferHashedMirrors","1"),("preferLocalBuild","1"),("propagatedBuildInputs",""),("propagatedNativeBuildInputs",""),("showURLs",""),("stdenv","/nix/store/cckh9b9b92zb3a6jincm8aqdm4bff73l-stdenv-linux"),("strictDeps",""),("system","x86_64-linux"),("urls","https://rust-lang.gallery.vsassets.io/_apis/public/gallery/publisher/rust-lang/extension/rust-analyzer/0.4.1260/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage")])
```
