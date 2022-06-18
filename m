From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeDBusConf: reduce build closure
Date: Sat, 18 Jun 2022 11:01:43 +0000
Message-ID: <178124.c1159444776@nixpkgs.nixlore.dev>
In-Reply-To: <178124@nixpkgs.nixlore.dev>
References: <178124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178124#issuecomment-1159444776
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like my mental model of `mkDerivation` was still off. I thought it worked similarly to `buildEnv` where it does not really matter what output is specified but it turns out (as I understand it now) that evaluation just runs `chooseDevOutputs` on inputs, and the other outputs are actually picked up at build time from `propagated-build-inputs` file, when present in the chosen (`dev`/`out`/primary) output.

```diff
- /nix/store/r9agajdjagf7vq640fql3j3sbhs588wh-dbus-1.drv:{out}
+ /nix/store/l777vhgbiw55iyac56vs2wjqm52n97z4-dbus-1.drv:{out}
• The set of input derivations named `dbus-1.14.0` do not match
• The set of input derivations named `libxslt-1.1.35` do not match
• The environments do not match:
    buildInputs=''
-    /nix/store/f1vf3qp1pbjrrxnskkaxv4hhl7pqf01p-dbus-1.14.0-dev
+    /nix/store/rq558bchx7fscjzl111lwbfi2dlblhxq-dbus-1.14.0
''
    nativeBuildInputs=''
-    /nix/store/xjvn8093khjzwjhn8ixgqjbiwwlpk6w6-libxslt-1.1.35-dev /nix/store/hgwlwph2989gwpzr4dn5qfql168ns194-hook
+    /nix/store/v9awz1pphpb1dbgc1h38i3mj2h3klvsf-libxslt-1.1.35-bin /nix/store/hgwlwph2989gwpzr4dn5qfql168ns194-hook
''
```
