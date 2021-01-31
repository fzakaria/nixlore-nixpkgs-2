From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installer.luksroot test failing on master (sometimes)
Date: Sun, 31 Jan 2021 20:47:12 +0000
Message-ID: <111223.c770448128@nixpkgs.nixlore.dev>
In-Reply-To: <111223@nixpkgs.nixlore.dev>
References: <111223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111223#issuecomment-770448128
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And this succeeds:

```diff
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -76,7 +76,7 @@ let
       def assemble_qemu_flags():
           flags = "-cpu max"
           ${if system == "x86_64-linux"
-            then ''flags += " -m 768"''
+            then ''flags += " -m 1024"''
             else ''flags += " -m 512 -enable-kvm -machine virt,gic-version=host"''
           }
           return flags
```

Opened #111495.
