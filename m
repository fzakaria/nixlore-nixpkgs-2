From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-postfix-exporter: whitelist addr-family `AF_UNIX`
Date: Fri, 03 Dec 2021 17:09:10 +0000
Message-ID: <148471.c985685679@nixpkgs.nixlore.dev>
In-Reply-To: <148471@nixpkgs.nixlore.dev>
References: <148471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148471#issuecomment-985685679
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we add a test for that metric or does it reconfigure extra config? I'm not sure about its semantics.

```diff
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index d069854328a..f0f83e9e7c7 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -564,6 +564,9 @@ let
         wait_for_unit("postfix.service")
         wait_for_unit("prometheus-mail-exporter.service")
         wait_for_open_port(9225)
+        wait_until_succeeds(
+            "curl -sSf http://localhost:9225/metrics | grep 'postfix_up{\"/var/lib/postfix/queue/public/showq\"} 1'"
+        )
         wait_until_succeeds(
             "curl -sSf http://localhost:9225/metrics | grep 'mail_deliver_success{configname=\"testserver\"} 1'"
         )
```
