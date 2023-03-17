From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 17 Mar 2023 06:14:50 +0000
Message-ID: <219942.rc1139807939@nixpkgs.nixlore.dev>
In-Reply-To: <219942.patch.99438044e72b@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.patch.99438044e72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1139807939
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -188,6 +188,7 @@ in {
>    domination = handleTest ./domination.nix {};
>    dovecot = handleTest ./dovecot.nix {};
>    drbd = handleTest ./drbd.nix {};
> +  druid = import ./druid {inherit handleTest; package=pkgs.hadoop2;};

```suggestion
  druid = import ./druid {inherit handleTest; hadoopPackage=pkgs.hadoop;};
```

- change attr name to avoid confusion about what "package" means
- test with the default hadoop package
