From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laspy: init at 2.3.0
Date: Wed, 25 Jan 2023 17:18:20 +0000
Message-ID: <212331.rc1086930157@nixpkgs.nixlore.dev>
In-Reply-To: <212331.rc1086333169@nixpkgs.nixlore.dev>
References: <212331@nixpkgs.nixlore.dev> <212331.rc1086333169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212331#discussion_r1086930157
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/laszip/default.nix b/pkgs/development/python-modules/laszip/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  preBuild = ''
> +    cd ..
> +  '';
> +
> +  doCheck = false;

there are no tests, which causes pytest to fail, which causes the stdenv setup script to fail in a strange way:

```
python3.10-laszip-python> pytestCheckPhase
python3.10-laszip-python> Executing pytestCheckPhase
python3.10-laszip-python> ============================= test session starts ==============================
python3.10-laszip-python> platform linux -- Python 3.10.9, pytest-7.2.0, pluggy-1.0.0
python3.10-laszip-python> rootdir: /build/source
python3.10-laszip-python> collected 0 items                                                              
python3.10-laszip-python> ============================ no tests ran in 0.00s =============================
python3.10-laszip-python> /nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux/setup: line 1570: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/y5yxbycasvpv9idk4c00vd8alzmsnpa0-python3.10-laszip-python-0.2.1.drv' failed with exit code 5;
       last 10 log lines:
       > Check whether the following modules can be imported: laszip
       > pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.10.9, pytest-7.2.0, pluggy-1.0.0
       > rootdir: /build/source
       > collected 0 items                                                              
       >
       > ============================ no tests ran in 0.00s =============================
       > /nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux/setup: line 1570: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/y5yxbycasvpv9idk4c00vd8alzmsnpa0-python3.10-laszip-python-0.2.1.drv'.
```
