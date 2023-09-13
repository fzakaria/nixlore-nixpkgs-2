From: "PuercoPop" <PuercoPop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-modules: Allow the user to specify files the Gemfile depends on
Date: Wed, 13 Sep 2023 04:14:07 +0000
Message-ID: <254658.c1716914812@nixpkgs.nixlore.dev>
In-Reply-To: <254658@nixpkgs.nixlore.dev>
References: <254658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254658#issuecomment-1716914812
X-GitHub-Login: PuercoPop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given .ruby-version is pretty common, what if we make bundlerEnv generate that file based on ruby.version that's passed to bundlerEnv ?

I don't think it is a good idea to unconditionally do work that is only needed for some configurations. 

As an update, @marsam pointed out to me that extraConfigPaths is meant for this purpose, ie. for copying files that the Gemfile depends on into the gemfile-and-lockfile so that the Gemfile can see them. It is used by [GitLab package] to copy vendored gems. The problem that I encounter when trying to use it is that because I want to copy a file, if I add the file to the store the file gets copied with its hash as a prefix. If I make the following changes to use the extraConfigPaths

```patch
modified   shell.nix
@@ -11,13 +11,14 @@
 }:
 let
   ruby = pkgs.ruby_3_2;
+  ruby-version = builtins.path {  name = ".ruby-version "; path = ./.ruby-version; };
   gems = pkgs.bundlerEnv {
     name = "gems";
     inherit ruby;
     gemfile = ./Gemfile;
     lockfile = ./Gemfile.lock;
     gemset = ./gemset.nix;
-    gemfileExtraFiles = [ ./.ruby-version ];
+    extraConfigPaths = [ ruby-version ];
   };
 in
 pkgs.mkShell {
```

the file gets copied as `fgy75d7ylhrqr8ynwaqj6l8jx74pm6xg-.ruby-version` instead of .ruby-version. Can you think of a way around it?

```shell
cd ~/src/nixpkgs-181693
$ grep BUNDLE_GEMFILE /nix/store/faa61v9799pa0kgh5k1k09ymfldlk8h7-gems/bin/rackup
ENV["BUNDLE_GEMFILE"] = "/nix/store/n21j49kkn95fr5dwd3k8pkpv28z8hjf3-gemfile-and-lockfile/Gemfile"
cd ~/src/nixpkgs-181693
$ ls /nix/store/n21j49kkn95fr5dwd3k8pkpv28z8hjf3-gemfile-and-lockfile/
fgy75d7ylhrqr8ynwaqj6l8jx74pm6xg-.ruby-version  Gemfile  Gemfile.lock
cd ~/src/nixpkgs-181693
```

In light of the existance of extraConfigPaths, it seems that I should close this PR and when I figure how to use it for my use case open a new PR updating the documentation?

[GitLab package]: https://github.com/NixOS/nixpkgs/blob/acc0ac92ee3a350d16d41450cf63f3e6106e1938/pkgs/applications/version-management/gitlab/default.nix#L44
