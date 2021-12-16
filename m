From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_itk: init at 2.4.7-04
Date: Thu, 16 Dec 2021 03:32:33 +0000
Message-ID: <147015.c995408330@nixpkgs.nixlore.dev>
In-Reply-To: <147015@nixpkgs.nixlore.dev>
References: <147015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147015#issuecomment-995408330
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@karantan Once the second commit has been dropped I believe this is the configuration required to use this package effectively:
```nix
services.httpd.mpm = "prefork";
services.httpd.extraModules = [ { name = "mpm_itk"; path = "${pkgs.apacheHttpdModules.mod_itk}/modules/mpm_itk.so"; } ];
services.httpd.extraConfig = ''
  # put your mod_itk specific declarations here
'';

systemd.services.httpd.serviceConfig = {
  User = lib.mkForce "root";
  Group = lib.mkForce "root";
};
```
