From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.automx2: init at 2022.01
Date: Sat, 16 Sep 2023 00:39:58 +0000
Message-ID: <255353.rc1327877878@nixpkgs.nixlore.dev>
In-Reply-To: <255353.rc1327866272@nixpkgs.nixlore.dev>
References: <255353@nixpkgs.nixlore.dev> <255353.rc1327866272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255353#discussion_r1327877878
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/automx2/default.nix b/pkgs/development/python-modules/automx2/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    flask
> +    flask-migrate
> +    ldap3
> +  ];
> +

I'd like to but both the approaches given there seem to error out in somewhat mysterious ways.  If I use

```nix
  nativeCheckInputs = [ pytest ];
  checkPhase = ''
    runHook preCheck
    pytest
    runHook postCheck
  '';
```

I get
```
============================= test session starts ==============================
platform linux -- Python 3.10.12, pytest-7.4.0, pluggy-1.2.0
rootdir: /build/automx2-2022.1
collected 0 items                                                              

============================ no tests ran in 0.00s =============================
error: builder for '/nix/store/c9rxp7m26fx7sm1259mpsnc8iplxdwkz-python3.10-automx2-2022.1.drv' failed with exit code 5;
       last 10 log lines:
       > patching script interpreter paths in /nix/store/n7mbvy8sqlninhgkciq3kzia66pqiv9j-python3.10-automx2-2022.1-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > running install tests
       > ============================= test session starts ==============================
       > platform linux -- Python 3.10.12, pytest-7.4.0, pluggy-1.2.0
       > rootdir: /build/automx2-2022.1
       > collected 0 items                                                              
       >
       > ============================ no tests ran in 0.00s =============================
       For full logs, run 'nix log /nix/store/c9rxp7m26fx7sm1259mpsnc8iplxdwkz-python3.10-automx2-2022.1.drv'.
```

Whereas if I try to use `pytestCheckHook` in `nativeCheckInputs`, I get:

```
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.10.12, pytest-7.4.0, pluggy-1.2.0
       > rootdir: /build/automx2-2022.1
       > collected 0 items                                                              
       >
       > ============================ no tests ran in 0.00s =============================
       > /nix/store/vr6wwdxkmyy44sg0gwxi10b8fc5zhwz0-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/mh6wg0ls8bfwzqwm9b7h88zvr4pk8syy-python3.10-automx2-2022.1.drv'.
```

If you have any ideas as to how to fix this I'd be appreciative, otherwise I'll have to have a look at them in the morning.

`pythonImportsCheck` works fine though.
