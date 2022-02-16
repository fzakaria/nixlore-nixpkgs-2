From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nats-server: 2.7.0 -> 2.7.2
Date: Wed, 16 Feb 2022 21:18:19 +0000
Message-ID: <158847.c1042319585@nixpkgs.nixlore.dev>
In-Reply-To: <158847@nixpkgs.nixlore.dev>
References: <158847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158847#issuecomment-1042319585
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why the nats test is broken as it is, it used to work when I first committed it. I based it on the mosquitto test but that has since changed to a different structure (running pub/sub in parallel instead of via a background job with `&`). The following diff adapts the nats test to the mosquitto test changes. I verified it running on stable and on this PR.

```patch
diff --git a/nixos/tests/nats.nix b/nixos/tests/nats.nix
index bee36f262f4..c650904e53b 100644
--- a/nixos/tests/nats.nix
+++ b/nixos/tests/nats.nix
@@ -45,21 +45,19 @@ in import ./make-test-python.nix ({ pkgs, lib, ... }: {
             "{}"
         ).format(" ".join(args))
 
+    def parallel(*fns):
+        from threading import Thread
+        threads = [ Thread(target=fn) for fn in fns ]
+        for t in threads: t.start()
+        for t in threads: t.join()
+
     start_all()
     server.wait_for_unit("nats.service")
 
-    client1.fail("test -f ${file}")
-
-    # Subscribe on topic on client1 and echo messages to file.
-    client1.execute("({} | tee ${file} &)".format(nats_cmd("sub", "--raw", "${topic}")))
-
-    # Give client1 some time to subscribe.
-    client1.execute("sleep 2")
-
-    # Publish message on client2.
-    client2.execute(nats_cmd("pub", "${topic}", "hello"))
-
-    # Check if message has been received.
-    client1.succeed("grep -q hello ${file}")
+    with subtest("pub sub"):
+        parallel(
+            lambda: client1.succeed(nats_cmd("sub", "--count", "1", "${topic}")),
+            lambda: client2.succeed("sleep 2 && {}".format(nats_cmd("pub", "${topic}", "hello"))),
+        )
   '';
 })
diff --git a/pkgs/tools/system/natscli/default.nix b/pkgs/tools/system/natscli/default.nix
index 97a690690ac..3805f5c0ea3 100644
--- a/pkgs/tools/system/natscli/default.nix
+++ b/pkgs/tools/system/natscli/default.nix
@@ -11,10 +11,10 @@ buildGoModule rec {
     owner = "nats-io";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-w0a2BzfRKf55hFgdaDLsR2YeC5Jqa2uynlRN2oGPX8g=";
+    sha256 = "sha256-C4eCRL62VMczq1a9fOFmeT2IohvN2WcXwA456ID4AgI=";
   };
 
-  vendorSha256 = "sha256-kt6KflivmsG6prxWXtODcXSP2sNn4daH8ruZMxYLk3g=";
+  vendorSha256 = "sha256-7yb7qeCUJ64l8MDVNyMYlxU6416Uh/pUGpqS3/H2x/g=";
 
   meta = with lib; {
     description = "NATS Command Line Interface";
```

I'm not sure if this PR is the place to update the nats test? Let me know if you want me to create a new PR for it.

PS. I noticed that the hashes of natscli were wrong, the version currently packaged is not 0.0.28 but some older version which was not supporting the `count` argument on `nats sub`.
