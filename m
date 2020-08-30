From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sun, 30 Aug 2020 19:58:02 +0000
Message-ID: <96638.c683463413@nixpkgs.nixlore.dev>
In-Reply-To: <96638@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#issuecomment-683463413
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer thanks for feedback and help so fare. I have one problem/question left. 

If I make a nix-shell with the following script:
```
with import ./nixpkgs { };

pkgs.mkShell rec {
  buildInputs = [
    python37Packages.databricks-connect
  ];
}
```
then using the python package `pyspark` and running the cli cmd `pyspark` works fine.

But if I install an environment with `nix-env -if` and the file:
```
with import ./nixpkgs {};

python37.withPackages (ps: with ps; [ databricks-connect  ])

```
Then I have to manually set the environment variable `JAVA_HOME` to get `pyspark` python package and `pyspark` cli command to work.

Do you have any clue what the problem can be? I think it can be something with the wrapping.
