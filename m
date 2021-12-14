From: "karantan" <karantan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_itk: init at 2.4.7-04
Date: Tue, 14 Dec 2021 09:52:43 +0000
Message-ID: <147015.c993363585@nixpkgs.nixlore.dev>
In-Reply-To: <147015@nixpkgs.nixlore.dev>
References: <147015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147015#issuecomment-993363585
X-GitHub-Login: karantan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, sorry for the late response. I had some problems rebuilding NixOS with these changes. I'm not sure what was the problem because I repeated the same process today and I was able to successfully rebuild this branch: https://github.com/NixOS/nixpkgs/compare/master...NorfairKing:mod_itk

But I think something is missing. Or maybe I'm just not configuring this correctly.

I added `mpm = "itk";` to the `services.httpd` section (rebuild nixos) and there was no changes to the /etc/httpd/httpd.conf file. I should see
```
    <IfModule itk.c>
        MaxClients           ${toString cfg.maxClients}
        MaxRequestsPerChild  ${toString cfg.maxRequestsPerChild}
    </IfModule>
```
but it's not there.

Also, I don't see that the module is loaded. I checked `ls /nix/store/x...-apache-httpd-2.4.47/modules/` and it's not there.

At this point I added "itk" to the `services.httpd.extraModules` list and repeated this process ^^ but the results were the same.
