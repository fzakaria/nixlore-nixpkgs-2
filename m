From: "karantan" <karantan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_itk: init at 2.4.7-04
Date: Tue, 23 Nov 2021 08:44:47 +0000
Message-ID: <147015.r813354629@nixpkgs.nixlore.dev>
In-Reply-To: <147015@nixpkgs.nixlore.dev>
References: <147015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147015#pullrequestreview-813354629
X-GitHub-Login: karantan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tested this on NixOS 21.05 and it worked.

You need to set `services.httpd.mpm = "prefork"; # mpm-itk needs "prefork"` and `extraModules = [ "proxy_fcgi" "status" { name = "mpm_itk"; path = "${pkgs.callPackage ./mod_itk.nix {}}/modules/mpm_itk.so"; } ];`.

After this gets merged you should be enable it like this: `extraModules = [ "proxy_fcgi" "status" pkgs.mod_itk ];`

Reviewed-by: karantan <karantan@users.noreply.github.com>
