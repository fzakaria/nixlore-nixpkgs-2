From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Mon, 31 Aug 2020 10:36:34 +0000
Message-ID: <96638.c683700967@nixpkgs.nixlore.dev>
In-Reply-To: <96638@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#issuecomment-683700967
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATE
Have now figured out that you do not have to set JAVA_HOME manually after installing `pythonPackages.databricks-connect`. If you install with`nix-env `and the following file:
```
with import ./nixpkgs {};
buildEnv {
  name = "bricks";
  paths = [
    (python37.withPackages (ps: with ps; [ databricks-connect  ]))
    jdk
  ];
}
```
Then everything works fine. 

But as you can see I have to add `jdk` in the environment. That is strange since it is already added as an dependency in the expression for `pythonPackages.databricks-connect`. Any advice to how I can avoid this?
