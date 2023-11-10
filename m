From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.dynd: Fix broken build
Date: Fri, 10 Nov 2023 17:30:13 +0000
Message-ID: <187100.c1806141472@nixpkgs.nixlore.dev>
In-Reply-To: <187100@nixpkgs.nixlore.dev>
References: <187100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187100#issuecomment-1806141472
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes 3.10 build

3.11 is broken
```
python3.11-dynd> setup.py:38: DeprecationWarning: SO is deprecated, use EXT_SUFFIX
python3.11-dynd>   suffix = sysconfig.get_config_var('SO')
python3.11-dynd> Traceback (most recent call last):
python3.11-dynd>   File "/build/source/nix_run_setup", line 8, in <module>
python3.11-dynd>     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
python3.11-dynd>   File "setup.py", line 178, in <module>
python3.11-dynd>     setup(
python3.11-dynd>   File "/nix/store/c2g2jfc4bxk447qh1ddljdw17nwmn4kg-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/setuptools/__init__.py", line 103, in setup
python3.11-dynd>     return distutils.core.setup(**attrs)
python3.11-dynd>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.11-dynd>   File "/nix/store/c2g2jfc4bxk447qh1ddljdw17nwmn4kg-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/setuptools/_distutils/core.py", line 185, in setup
python3.11-dynd>     return run_commands(dist)
python3.11-dynd>            ^^^^^^^^^^^^^^^^^^
python3.11-dynd>   File "/nix/store/c2g2jfc4bxk447qh1ddljdw17nwmn4kg-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/setuptools/_distutils/core.py", line 201, in run_commands
python3.11-dynd>     dist.run_commands()
python3.11-dynd>   File "/nix/store/c2g2jfc4bxk447qh1ddljdw17nwmn4kg-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/setuptools/_distutils/dist.py", line 969, in run_commands
python3.11-dynd>     self.run_command(cmd)
python3.11-dynd>   File "/nix/store/c2g2jfc4bxk447qh1ddljdw17nwmn4kg-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/setuptools/dist.py", line 989, in run_command
python3.11-dynd>     super().run_command(command)
python3.11-dynd>   File "/nix/store/c2g2jfc4bxk447qh1ddljdw17nwmn4kg-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/setuptools/_distutils/dist.py", line 988, in run_command
python3.11-dynd>     cmd_obj.run()
python3.11-dynd>   File "/nix/store/4xqngqd5hyvyxhilms9xagw4yn6a78z7-python3.11-wheel-0.41.1/lib/python3.11/site-packages/wheel/bdist_wheel.py", line 349, in run
python3.11-dynd>     self.run_command("build")
python3.11-dynd>   File "/nix/store/c2g2jfc4bxk447qh1ddljdw17nwmn4kg-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/setuptools/_distutils/cmd.py", line 318, in run_command
python3.11-dynd>     self.distribution.run_command(command)
python3.11-dynd>   File "/nix/store/c2g2jfc4bxk447qh1ddljdw17nwmn4kg-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/setuptools/dist.py", line 989, in run_command
python3.11-dynd>     super().run_command(command)
python3.11-dynd>   File "/nix/store/c2g2jfc4bxk447qh1ddljdw17nwmn4kg-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/setuptools/_distutils/dist.py", line 988, in run_command
python3.11-dynd>     cmd_obj.run()
python3.11-dynd>   File "/nix/store/c2g2jfc4bxk447qh1ddljdw17nwmn4kg-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/setuptools/_distutils/command/build.py", line 131, in run
python3.11-dynd>     self.run_command(cmd_name)
python3.11-dynd>   File "/nix/store/c2g2jfc4bxk447qh1ddljdw17nwmn4kg-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/setuptools/_distutils/cmd.py", line 318, in run_command
python3.11-dynd>     self.distribution.run_command(command)
python3.11-dynd>   File "/nix/store/c2g2jfc4bxk447qh1ddljdw17nwmn4kg-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/setuptools/dist.py", line 989, in run_command
python3.11-dynd>     super().run_command(command)
python3.11-dynd>   File "/nix/store/c2g2jfc4bxk447qh1ddljdw17nwmn4kg-python3.11-setuptools-68.2.2/lib/python3.11/site-packages/setuptools/_distutils/dist.py", line 988, in run_command
python3.11-dynd>     cmd_obj.run()
python3.11-dynd>   File "setup.py", line 117, in run
python3.11-dynd>     built_path = self.get_ext_built(name)
python3.11-dynd>                  ^^^^^^^^^^^^^^^^^^^^^^^^
python3.11-dynd>   File "setup.py", line 39, in get_ext_built
python3.11-dynd>     return os.path.join('dynd', *os.path.split(name)) + suffix
python3.11-dynd>            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~
python3.11-dynd> TypeError: can only concatenate str (not "NoneType") to str
```
