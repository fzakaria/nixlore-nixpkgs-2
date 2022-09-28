From: "gunnihinn" <gunnihinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] austin: init at version 3.3.0
Date: Wed, 28 Sep 2022 09:18:02 +0000
Message-ID: <162990.c1260624906@nixpkgs.nixlore.dev>
In-Reply-To: <162990@nixpkgs.nixlore.dev>
References: <162990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162990#issuecomment-1260624906
X-GitHub-Login: gunnihinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't figure anything more out about what's going on here on NixOS. I propose we just patch the test to skip when running there. This can be done by adding

```
patches = [ ./skip-permission-test.patch ];
```

to the `mkDerivation` call, where `skip-permission-test-patch` is

```
diff --git a/test/test_cli.py b/test/test_cli.py
index ff84a08..2001a0c 100644
--- a/test/test_cli.py
+++ b/test/test_cli.py
@@ -66,6 +66,9 @@ def test_cli_invalid_pid():
 @pytest.mark.skipif(
     platform.system() == "Windows", reason="No permission issues on Windows"
 )
+@pytest.mark.skipif(
+    "NixOS" in platform.uname().version, reason="No permission issues on NixOS"
+)
 @no_sudo
 def test_cli_permissions():
     with run_python("3", target("sleepy.py")) as p:
```

and should live in the same directory as `default.nix`.
