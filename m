From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openstackclient: init at 1.5
Date: Tue, 07 Sep 2021 18:28:07 +0000
Message-ID: <134282.rc703737906@nixpkgs.nixlore.dev>
In-Reply-To: <134282.patch.d49dbc18b61c@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev> <134282.patch.d49dbc18b61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282#discussion_r703737906
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-novaclient/default.nix b/pkgs/development/python-modules/python-novaclient/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    oslo-serialization
> +    oslo-utils
> +    prettytable
> +    stevedore
> +  ];
> +
> +  checkInputs = [ stestr testscenarios requests-mock ddt openssl ];
> +  checkPhase = ''

```
checkPhase = ''
  stestr run -e <(echo "novaclient.tests.unit.test_shell.ShellTestKeystoneV3.test_osprofiler
  novaclient.tests.unit.test_shell.ShellTest.test_osprofiler")
'';
```
