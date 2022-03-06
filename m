From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Sun, 06 Mar 2022 13:46:15 +0000
Message-ID: <162063.c1059965697@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1059965697
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If use nixops error check logrotate.conf. The nginx service is not installed on this server.

hm, how does that happen?
The build check will fail if there is a rule specifying users, but it should sed su/create/createolddir rules out to avoid the problem, and I don't see how you'd have something with logrotate if the service isn't enabled...

Could you print the content of /tmp/logrotate.conf  in configFile's checkPhase ?
e.g.
```diff
diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
index e4fd5ec1ae8e..29916f14e575 100644
--- a/nixos/modules/services/logging/logrotate.nix
+++ b/nixos/modules/services/logging/logrotate.nix
@@ -164,6 +164,7 @@ let
           -e "s/\(create \+[0-9]* *\|createolddir \+[0-9]* \+\) .*/\1 $user $group/" \
           -e "1imissingok" -e "s/nomissingok//" \
           $out > /tmp/logrotate.conf
+      cat /tmp/logrotate.conf
       # Since this makes for very verbose builds only show real error.
       # There is no way to control log level, but logrotate hardcodes
       # 'error:' at common log level, so we can use grep, taking care

```

Yes check can be disabled but we shouldn't fail so easily, I'd like to understand and fix it. Probably need to expand the sed replace rule and add whatever you have on line 36 there..
