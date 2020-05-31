From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.11.26 -> 2020.5.28
Date: Sun, 31 May 2020 09:38:57 +0000
Message-ID: <89164.c636446633@nixpkgs.nixlore.dev>
In-Reply-To: <89164@nixpkgs.nixlore.dev>
References: <89164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89164#issuecomment-636446633
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 947bbb4d12e on NixOS unstable:

Result of `nixpkgs-review pr 89164` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- pipenv

### Tested with some pure-python packages:

(Non-pure packages might require a FHS environment with certain libs available.)

<blockquote>
```bash
pipenv install ipython
```
output
```
Creating a virtualenv for this project…
Pipfile: /home/das-g/tmp/pipenv-foo/Pipfile
Using /nix/store/q732h09azy7lf0j30bnnhdl15p4rxpdy-python3-3.7.7/bin/python3.7m (3.7.7) to create virtualenv…
⠴ Creating virtual environment...created virtual environment CPython3.7.7.final.0-64 in 348ms
  creator CPython3Posix(dest=/home/das-g/.local/share/virtualenvs/pipenv-foo-7RzlY9FM, clear=False, global=False)
  seeder FromAppData(download=False, pip=latest, setuptools=latest, wheel=latest, via=copy, app_data_dir=/home/das-g/.local/share/virtualenv/seed-app-data/v1.0.1)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator,XonshActivator

✔ Successfully created virtual environment! 
Virtualenv location: /home/das-g/.local/share/virtualenvs/pipenv-foo-7RzlY9FM
Creating a Pipfile for this project…
⠋ Installing...Installing ipython…
Adding ipython to Pipfile's [packages]…
✔ Installation Succeeded 
Pipfile.lock not found, creating…
Locking [dev-packages] dependencies…
Locking [packages] dependencies…
Building requirements...
Resolving dependencies...
✔ Success! 
Updated Pipfile.lock (c8fa08)!
Installing dependencies from Pipfile.lock (c8fa08)…
  🐍   ▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉ 1/1 — 00:00:00
To activate this project's virtualenv, run pipenv shell.
Alternatively, run a command inside the virtualenv with pipenv run.
```
```bash
pipenv run ipython
```
output
```
Python 3.7.7 (default, Mar 10 2020, 06:34:06) 
Type 'copyright', 'credits' or 'license' for more information
IPython 7.15.0 -- An enhanced Interactive Python. Type '?' for help.

In [1]:
```
IPython session:
```
In [1]: ls                                                                      
Pipfile  Pipfile.lock

In [2]:  # Pressed Ctrl-d
Do you really want to exit ([y]/n)? 
```
```bash
pipenv install pytest
```
output
```
Installing pytest…
Adding pytest to Pipfile's [packages]…
✔ Installation Succeeded 
Pipfile.lock (c8fa08) out of date, updating to (ae86da)…
Locking [dev-packages] dependencies…
Locking [packages] dependencies…
Building requirements...
Resolving dependencies...
✔ Success! 
Updated Pipfile.lock (ae86da)!
Installing dependencies from Pipfile.lock (ae86da)…
  🐍   ▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉ 3/3 — 00:00:00
To activate this project's virtualenv, run pipenv shell.
Alternatively, run a command inside the virtualenv with pipenv run.
```
```bash
pipenv shell
```
output
```
Launching subshell in virtual environment…
. /home/das-g/.local/share/virtualenvs/pipenv-foo-7RzlY9FM/bin/activate
(pipenv-foo) $>
```
pipenv shell session:
```
(pipenv-foo) $> pytest
============================= test session starts ==============================
platform linux -- Python 3.7.7, pytest-5.4.2, py-1.8.1, pluggy-0.13.1
rootdir: /home/das-g/tmp/pipenv-foo
collected 0 items                                                              

============================ no tests ran in 0.00s =============================
(pipenv-foo) $> exit
```
```bash
pipenv --rm
```
output:
```
Removing virtualenv (/home/das-g/.local/share/virtualenvs/pipenv-foo-7RzlY9FM)…
```
```bash
pipenv install
```
output
```
Creating a virtualenv for this project…
Pipfile: /home/das-g/tmp/pipenv-foo/Pipfile
Using /nix/store/q732h09azy7lf0j30bnnhdl15p4rxpdy-python3-3.7.7/bin/python3.7m (3.7.7) to create virtualenv…
⠼ Creating virtual environment...created virtual environment CPython3.7.7.final.0-64 in 225ms
  creator CPython3Posix(dest=/home/das-g/.local/share/virtualenvs/pipenv-foo-7RzlY9FM, clear=False, global=False)
  seeder FromAppData(download=False, pip=latest, setuptools=latest, wheel=latest, via=copy, app_data_dir=/home/das-g/.local/share/virtualenv/seed-app-data/v1.0.1)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator,XonshActivator

✔ Successfully created virtual environment! 
Virtualenv location: /home/das-g/.local/share/virtualenvs/pipenv-foo-7RzlY9FM
Installing dependencies from Pipfile.lock (ae86da)…
  🐍   ▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉ 23/23 — 00:00:03
To activate this project's virtualenv, run pipenv shell.
Alternatively, run a command inside the virtualenv with pipenv run.

```
```bash
pipenv run pip freeze
```
output
```
appdirs @ file:///build/appdirs-1.4.3/dist/appdirs-1.4.3-py2.py3-none-any.whl
attrs==19.3.0
backcall==0.1.0
certifi @ file:///build/certifi-2020.4.5.1/dist/certifi-2020.4.5.1-py2.py3-none-any.whl
decorator==4.4.2
distlib @ file:///build/distlib-0.3.0/dist/distlib-0.3.0-py3-none-any.whl
filelock @ file:///build/filelock-3.0.12/dist/filelock-3.0.12-py3-none-any.whl
importlib-metadata @ file:///build/importlib_metadata-1.5.0/dist/importlib_metadata-1.5.0-py2.py3-none-any.whl
ipython==7.15.0
ipython-genutils==0.2.0
jedi==0.17.0
more-itertools @ file:///build/more-itertools-8.0.2/dist/more_itertools-8.0.2-py3-none-any.whl
packaging==20.4
parso==0.7.0
pexpect==4.8.0
pickleshare==0.7.5
pipenv @ file:///build/pipenv-2020.5.28/dist/pipenv-2020.5.28-py2.py3-none-any.whl
pluggy==0.13.1
prompt-toolkit==3.0.5
ptyprocess==0.6.0
py==1.8.1
Pygments==2.6.1
pyparsing==2.4.7
pytest==5.4.2
six @ file:///build/six-1.14.0/dist/six-1.14.0-py2.py3-none-any.whl
traitlets==4.3.3
virtualenv @ file:///build/virtualenv-20.0.21/dist/virtualenv-20.0.21-py2.py3-none-any.whl
virtualenv-clone @ file:///build/virtualenv-clone-0.5.4/dist/virtualenv_clone-0.5.4-py3-none-any.whl
wcwidth==0.1.9
zipp @ file:///build/zipp-0.6.0/dist/zipp-0.6.0-py2.py3-none-any.whl
```
```bash
cat Pipfile
```
output
```
[[source]]
name = "pypi"
url = "https://pypi.org/simple"
verify_ssl = true

[dev-packages]

[packages]
ipython = "*"
pytest = "*"

[requires]
python_version = "3.7"
```
</blockquote>

:+1: I'd say that looks good.
