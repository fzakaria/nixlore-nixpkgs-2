From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] write-qt-apps-hook.sh: use make-binary-wrapper for significant speedups
Date: Sun, 30 Apr 2023 10:26:30 +0000
Message-ID: <225881.c1528990334@nixpkgs.nixlore.dev>
In-Reply-To: <225881@nixpkgs.nixlore.dev>
References: <225881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225881#issuecomment-1528990334
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also kills gnuplot-qt:
```
make[3]: Nothing to be done for 'install-exec-am'.
 /nix/store/db6bfy1czsrfddhcb9xwcx9vb5aahv9c-coreutils-9.1/bin/mkdir -p '/nix/store/fmh89jbpd7kq9qqpn81m95qsh5wy7gw1-gnuplot-5.4.6/share/gnuplot/5.4/app-defaults'
 /nix/store/db6bfy1czsrfddhcb9xwcx9vb5aahv9c-coreutils-9.1/bin/mkdir -p '/nix/store/fmh89jbpd7kq9qqpn81m95qsh5wy7gw1-gnuplot-5.4.6/share/gnuplot/5.4'
 /nix/store/db6bfy1czsrfddhcb9xwcx9vb5aahv9c-coreutils-9.1/bin/install -c -m 644 Gnuplot '/nix/store/fmh89jbpd7kq9qqpn81m95qsh5wy7gw1-gnuplot-5.4.6/share/gnuplot/5.4/app-defaults'
 /nix/store/db6bfy1czsrfddhcb9xwcx9vb5aahv9c-coreutils-9.1/bin/install -c -m 644 colors_default.gp colors_podo.gp colors_mono.gp gnuplotrc '/nix/store/fmh89jbpd7kq9qqpn81m95qsh5wy7gw1-gnuplot-5.4.6/share/gnuplot/5.4'
make[3]: Leaving directory '/build/gnuplot-5.4.6/share'
make[2]: Leaving directory '/build/gnuplot-5.4.6/share'
make[1]: Leaving directory '/build/gnuplot-5.4.6/share'
make[1]: Entering directory '/build/gnuplot-5.4.6'
make[2]: Entering directory '/build/gnuplot-5.4.6'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/gnuplot-5.4.6'
make[1]: Leaving directory '/build/gnuplot-5.4.6'
<stdin>: In function 'main':
<stdin>:25:6: error: #error makeCWrapper: Unknown argument --run
<stdin>:26:6: error: #error makeCWrapper: Unknown argument . /nix/store/rwgvww93dwp0dyzmhwjyd9p6nd95wiqh-set-gdfontpath-from-fontconfig.sh
```
