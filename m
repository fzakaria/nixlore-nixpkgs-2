From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoipupdate.conf derivation is rebuilt every system deployment even when unchanged
Date: Mon, 28 Mar 2022 05:38:13 +0000
Message-ID: <164886.c1080215753@nixpkgs.nixlore.dev>
In-Reply-To: <164886@nixpkgs.nixlore.dev>
References: <164886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164886#issuecomment-1080215753
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The input derivation named `geoipupdate.conf` is what differs even though the underlying file is unchanged (even when made immutable with `chattr +i`):
```diff
• The input derivation named `etc` differs
• The input derivation named `etc` differs
  - /nix/store/28q9vlzkhvsdax243hy4v0inica2mx9p-etc.drv:{out}
  + /nix/store/dklbsmc5ff85rs6n75w38rwbdzhgzm7q-etc.drv:{out}
  • The input derivation named `system-units` differs
    - /nix/store/rgxiijv8j611cxjpxidlq1mlsc1bw0a9-system-units.drv:{out}
    + /nix/store/z9ca9qwf3lhswag5xxlh9dmhl544j05s-system-units.drv:{out}
    • The input derivation named `unit-geoipupdate.service` differs
      - /nix/store/79ac9angdfxv47hqxixddqzcq5s4zhg5-unit-geoipupdate.service.drv:{out}
      + /nix/store/7fs718v9fm7pdfl6jvjfbw2x49wcs8cw-unit-geoipupdate.service.drv:{out}
      • The input derivation named `start-pre-full-privileges` differs
        - /nix/store/fzr6h42sf1ladcvx160kwyqi9i5airlp-start-pre-full-privileges.drv:{out}
        + /nix/store/avaqflh3jcfb6x0h8jbngyjcsrbjhymr-start-pre-full-privileges.drv:{out}
        • The input derivation named `geoipupdate.conf` differs
          - /nix/store/z08lrg175h5iiz2n53nbw1ybpwlhqmpp-geoipupdate.conf.drv:{out}
          + /nix/store/kl5rg83bbbidb6qin8fa5h4yw1x2ckaq-geoipupdate.conf.drv:{out}
          • The environments do not match:
              text=''
              AccountID 123456
              DatabaseDirectory /var/lib/GeoIP
              EditionIDs GeoLite2-City GeoLite2-Country GeoLite2-ASN GeoIP2-City
-             LicenseKey /nix/store/29v8sayd8vck0akiblkxch67f82byhzs-source/secrets/maxmind/license_key.txt
+             LicenseKey /nix/store/rd2ni53na2nfhpbq03k4kgb7qj0wkbx9-source/secrets/maxmind/license_key.txt
```
