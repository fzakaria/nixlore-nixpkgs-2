From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Tue, 02 Feb 2021 15:48:27 +0000
Message-ID: <104003.rc568710277@nixpkgs.nixlore.dev>
In-Reply-To: <104003.rc568676607@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev> <104003.rc568676607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#discussion_r568710277
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-nested-routers/default.nix b/pkgs/development/python-modules/drf-nested-routers/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0rizimr0sxzspc8gn1fd2z1bp62x0wkkr29vwr4nbcg96dik4slx";
> +  };
> +
> +  propagatedBuildInputs = [ django djangorestframework setuptools ];
> +
> +  # django.core.exceptions.ImproperlyConfigured: Requested setting REST_FRAMEWORK, but settings are not configured. You must either define the environment variable DJANGO_SETTINGS_MODULE or call settings.configure() before accessing settings.
> +  doCheck = false;

I noticed that `runtests.py` & `tests/` aren't included in the published package.
The only published tests are in [`rest_framework_nested/runtests/`](https://github.com/alanjds/drf-nested-routers/tree/master/rest_framework_nested/runtests) and they're failing without any helpful error message:
```
builder for '/nix/store/gbfv4g234myqc595d7w9rspgmkjadqhn-python3.8-drf-nested-routers-0.92.5.drv' failed with exit code 1; last 10 log lines:
  Executing pythonRemoveTestsDir
  Finished executing pythonRemoveTestsDir
  running install tests
  > /build/drf-nested-routers-0.92.5/rest_framework_nested/runtests/runtests.py(33)main()
       32
  ---> 33     test_runner = TestRunner()
       34     if len(sys.argv) == 2:

  ipdb>
  Exiting Debugger.
```
