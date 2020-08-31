From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Mon, 31 Aug 2020 20:17:01 +0000
Message-ID: <96638.c684014405@nixpkgs.nixlore.dev>
In-Reply-To: <96638@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#issuecomment-684014405
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jonringer, I hope I can contribute more. 

Regarding the `nix-shell` and `nix-env`, I think you misunderstood my question. 

`nix-shell ` works as expected with the following expression: 
```
with import ./nixpkgs { };

pkgs.mkShell {
  buildInputs = [
    python37Packages.databricks-connect
  ];
}
```
But if I install `databricks-connect` with `nix-env` with the 
following expression: 
```
with import ./nixpkgs {};
buildEnv {
  name = "bricks";
  paths = [
    (python37.withPackages (ps: with ps; [ databricks-connect  ]))
  ];
}
```
Then it do not work as expected. But if I add `jdk` to paths, like so: 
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
Then everything works fine as in the `nix-shell` case. I think this is strange since
`jdk` is already added as an dependency to `databricks-connect`. Is it anyway we can fix this 
so it works as expected?
