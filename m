From: "quinn-dougherty" <quinn-dougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Seafile 10
Date: Mon, 27 Nov 2023 20:41:27 +0000
Message-ID: <249523.c1828567592@nixpkgs.nixlore.dev>
In-Reply-To: <249523@nixpkgs.nixlore.dev>
References: <249523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249523#issuecomment-1828567592
X-GitHub-Login: quinn-dougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Make sure you pull the latest reference (https://github.com/NixOS/nixpkgs/commit/a312393f1432d5b39a7215ef8d847c13c007ede3), you might have cache somewhere.

The flake was locked just a few minutes before I sent that message. Everything about my infra is flakes, I don't know how something cached would interfere. 

It turned out that maybe my overlay code was bad, so instead I just passed your fork's flake input into the module and used `seafilePackage = inputs.nixpkgs-seafile.legacyPackages.${system}.seafile-server`. (`ls /nix/store | grep -E "sea(file|hub)"` confirms a v10 of the server was built, but not of the hub). I have graduated to a new error, presumably because `seahub` is still a v9. 

```
admin@a-guy-for-a-thing ~> systemctl status seaf-server.service
× seaf-server.service - Seafile server
     Loaded: loaded (/etc/systemd/system/seaf-server.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Mon 2023-11-27 12:37:03 PST; 3min 41s ago
   Duration: 3h 27min 15.654s
    Process: 564015 ExecStartPre=/nix/store/yzs2zbhvyjfi3y6khv0l5x9wc4w69lbr-unit-script-seaf-server-pre-start/bin/seaf-server-pre-start (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 28ms

Nov 27 12:37:03 a-guy-for-a-thing systemd[1]: Starting Seafile server...
Nov 27 12:37:03 a-guy-for-a-thing seaf-server-pre-start[564015]: Unsupported upgrade
Nov 27 12:37:03 a-guy-for-a-thing systemd[1]: seaf-server.service: Control process exited, code=exited, status=1/FAILURE
Nov 27 12:37:03 a-guy-for-a-thing systemd[1]: seaf-server.service: Failed with result 'exit-code'.
Nov 27 12:37:03 a-guy-for-a-thing systemd[1]: Failed to start Seafile server.
```

Presumably the [lack of `seahubPackage` option](https://search.nixos.org/options?channel=unstable&show=services.seafile.seafilePackage&from=0&size=50&sort=relevance&type=packages&query=seafile) is hurting me at this moment, I'll try to write correct overlay code in a sec.
