From: "ksilp" <ksilp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Tue, 11 Jul 2023 15:41:09 +0000
Message-ID: <240509.c1631060277@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1631060277
X-GitHub-Login: ksilp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.fluidattacks.com/tech/scanner/standalone/casa

FYI @carosy24 
Searching for "Standalone CASA" yields above working URL for the documentations. They changed it.

I just ran a scan by doing (note that my mac is arm64, not amd64)

```
docker pull ghcr.io/fluidattacks/makes/arm64:latest
docker run -v {path to local repo folder}:/working-dir ghcr.io/fluidattacks/makes/arm64 m gitlab:fluidattacks/universe@trunk /skims scan ./fluid-config.yaml
```
Note that "fluid-config.yaml" should be in your {path to local repo folder}
And it scanned ok

```
                                    🦄 Makes                                    
                                  v23.06-linux                                  

───────────────── Fetching gitlab:fluidattacks/universe@trunk ──────────────────

Initialized empty Git repository in /tmp/makes-dl1xvcin/.git/
From gitlab:fluidattacks/universe@trunk
From https://gitlab.com/fluidattacks/universe
 * [new branch]      trunk      -> trunk
Switched to branch 'trunk'

──────────────────────── Building project configuration ────────────────────────

copying path '/nix/store/c643sha3d4s7lz1m9la7p8ir2js1k846-glibc-locales-2.37-8' from 'https://cache.nixos.org'...
copying path '/nix/store/a53zs80y05bxg89m04i0vhp0ql6pgcyb-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/440qzgd3798c0hji75j7c05x2a6ibidz-curl-8.0.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/a6i0pb9z5008drpp3w2fhjhkac9bfr29-gnu-config-2021-01-25' from 'https://cache.nixos.org'...
copying path '/nix/store/qv951z365dxmw08v138xlgmwasdpl38v-gcc-12.2.0-libgcc' from 'https://cache.nixos.org'...

...
...
...

[WARNING] File too large: /working-dir/admin-app/web-app/js/common-external/pako_inflate_2.0.4.js, ignoring
[WARNING] File too large: /working-dir/admin-app/web-app/js/common-external/twilio-sync-3.0.6.js, ignoring
[WARNING] File too large: /working-dir/mobile/RingioMobile-iOS/CordovaLib/javascript/cordova-2.1.0.js, ignoring
[INFO] An output file has been written: /working-dir/Fluid-Attacks-Results.csv
[INFO] Summary: ** vulnerabilities were found in your targets.

───────────────────────────────── 🌠 Success! ──────────────────────────────────
```
Fluid-Attacks-Results.csv would be in your {path to local repo folder}
