From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: fix switchTest
Date: Sat, 26 Feb 2022 06:41:14 +0000
Message-ID: <161859.c1051695314@nixpkgs.nixlore.dev>
In-Reply-To: <161859@nixpkgs.nixlore.dev>
References: <161859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161859#issuecomment-1051695314
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It illustrates a real problem with the service (in my opinion), let's fix logrotate :)

The following fixes it for me:
```
diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
index 77e4fc395981..082cf92ff4ef 100644
--- a/nixos/modules/services/logging/logrotate.nix
+++ b/nixos/modules/services/logging/logrotate.nix
@@ -167,7 +167,6 @@ in
 
     systemd.services.logrotate = {
       description = "Logrotate Service";
-      wantedBy = [ "multi-user.target" ];
       startAt = "hourly";
 
       serviceConfig = {

```

And logrotate.timer is still enabled,  so the service will run every hour as expected... It can still start randomly during the test, but you won't get the "new units has been started" as it won't be started directly by the switch so I think test won't fail.

I'll submit this as a PR with a new test in nixosTests.logrotate to make sure the timer stays enabled, just need to figure out how to wait for the service to have run automatically after a date change...
