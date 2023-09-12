From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-modules: Allow the user to specify files the Gemfile depends on
Date: Tue, 12 Sep 2023 03:50:32 +0000
Message-ID: <254658.c1714920294@nixpkgs.nixlore.dev>
In-Reply-To: <254658@nixpkgs.nixlore.dev>
References: <254658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254658#issuecomment-1714920294
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PuercoPop  I am not sure if adding .ruby-version file will solve most obvious issue, is that ruby version coming  from nixpkgs
 will not always be same as what specified in .ruby-version

here is a workaround for your example repository

```
+  gemfile = pkgs.runCommand "gem" { } ''
+    cp ${./Gemfile} $out
+    substituteInPlace $out --replace "file: '.ruby-version'" "'${pkgs.ruby_3_2.version}'"
+  '';
   ruby = pkgs.ruby_3_2;
   gems = pkgs.bundlerEnv {
     name = "gems";
     inherit ruby;
-    gemfile = ./Gemfile;
+    gemfile = gemfile;

```
