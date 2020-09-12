From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/go: Document respected attributes better
Date: Sat, 12 Sep 2020 20:46:19 +0000
Message-ID: <97856.c691545428@nixpkgs.nixlore.dev>
In-Reply-To: <97856@nixpkgs.nixlore.dev>
References: <97856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97856#issuecomment-691545428
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having two ways of setting these is confusing.

I think that having both `buildFlags` and `buildFlagsArray` is just as confusing. And I had no success using either, with `buildFlags` I felt even further from success.

> Also this would mean buildGoModule handles ldflags differently from buildGoPackage.

I couldn't find any reference of `ldflags` used in `buildGoPackage`. Please correct me if my observation is wrong.

> I don't see that this is needed

The reality shows that sometimes it's super hard to get `buildFlagsArray` right so that the correct ldflags are used. Maybe something else is wrong there - maybe it's wrong shell quoting or something, I really can't put my finger on it.

@zowoq let's put this to the test: Let's take `gotify-cli` as an example. Currently, `$(nix-build -A gotify-cli)/bin/gotify --version` reports:

```
Version:   unknown
Commit:    unknown
BuildDate: unknown
```

Tell me if there's something wrong with this patch:

```patch
diff --git i/pkgs/tools/misc/gotify-cli/default.nix w/pkgs/tools/misc/gotify-cli/default.nix
index 9e9f3c84782..1b7f0fc9d57 100644
--- i/pkgs/tools/misc/gotify-cli/default.nix
+++ w/pkgs/tools/misc/gotify-cli/default.nix
@@ -19,6 +19,10 @@ buildGoModule rec {
     mv $out/bin/cli $out/bin/gotify
   '';
 
+  buildFlagsArray = [
+    "-ldflags='-X main.Version=${version} -X main.Commit=${version}'"
+  ];
+
   meta = with lib; {
     license = licenses.mit;
     homepage = "https://github.com/gotify/cli";
```

Why does applying this patch doesn't make `$(nix-build -A gotify-cli)/bin/gotify --version` spit the right variables?? If you think it's possible to achieve, please tell me how! You can use `NIX_DEBUG=6` to see both the bash commands being run by the builder, and the commands `link` is running when these flags are set.
