From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Tue, 27 Dec 2022 15:06:44 +0000
Message-ID: <201907.c1365968796@nixpkgs.nixlore.dev>
In-Reply-To: <201907@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#issuecomment-1365968796
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small patch:
```
@@ -368,8 +370,8 @@ in
     # Benefits from verbose sshd logging to observe failed login attempts,
     # so we set that here unless the user overrode it.
     services.openssh.logLevel = lib.mkDefault "VERBOSE";
-    services.fail2ban.jails.sshd = mkDefault {
+    services.fail2ban.jails.sshd = lib.mkIf config.services.openssh.enable (lib.mkDefault {
       settings = { port = concatMapStringsSep "," (p: toString p) config.services.openssh.ports; };
-    };
+    });
   };
 }

```
