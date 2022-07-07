From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_mbtiles: init at 2022-05-25
Date: Thu, 07 Jul 2022 17:04:51 +0000
Message-ID: <176164.c1177941200@nixpkgs.nixlore.dev>
In-Reply-To: <176164@nixpkgs.nixlore.dev>
References: <176164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176164#issuecomment-1177941200
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it works for me!
Steps to test:
1. Download sample raster map from https://slazav.xyz/maps/podm/all_podm.mbtiles into `/srv`
2. Configure apache:
```
  services.httpd.enable = true;
  services.httpd.adminAddr = "admin@example.com";
  services.httpd.extraModules = [
    # Note: name MUST be "mbtiles", otherwise it will not work
    { name = "mbtiles"; path = "${pkgs.mod_mbtiles}/modules/mod_mbtiles.so"; }
  ];
  services.httpd.virtualHosts.localhost = {
    extraConfig = ''
      MbtilesEnabled true
      MbtilesAdd podm "/srv/all_podm.mbtiles"
    '';
    listen = [
      { ip = "127.0.0.1"; port = 8080; }
    ];
  };
```
3. Try `http://127.0.0.1:8080/podm/{z}/{x}/{y}.png` url template (e.g. add new layer on https://nakarte.me)
