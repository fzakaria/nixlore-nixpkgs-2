From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: pythonPackages.virtualenv: 16.7.9 -> 20.0.21 fix #66366
Date: Sat, 23 May 2020 11:59:54 +0000
Message-ID: <88613.rc429539756@nixpkgs.nixlore.dev>
In-Reply-To: <88613.rc429526968@nixpkgs.nixlore.dev>
References: <88613@nixpkgs.nixlore.dev> <88613.rc429526968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88613#discussion_r429539756
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
> @@ -1,25 +1,48 @@
> [...]
> -  };
> +    sha256 = "1kxnxxwa25ghlkpyrxa8pi49v87b7ps2gyla7d1h6kbz9sfn45m1";
>  
> -  # Doubt this is needed - FRidh 2017-07-07
> -  pythonPath = [ recursivePthLoader ];
> +  };
>  
> -  patches = [ ./virtualenv-change-prefix.patch ];

hm, ok changing `shell.nix` to use only `pythons` `withPackages`, after getting closer to understanding the issue (don't know if i fully grok this yet) is giving totally different results (as a side note, i am thankful for that :)) and indeed now the `python27.withPackages` is totally refusing to be locked into .venv.

shell.nix
```nix

{ pkgs ? import <nixpkgs> {} }:

let
  pythons = [
    (pkgs.python37.withPackages (ps: [ps.virtualenv ps.automat]))
    (pkgs.python27.withPackages (ps: [ps.automat]))
    (pkgs.python35.withPackages (ps: [ps.automat]))
    (pkgs.python36.withPackages (ps: [ps.automat]))
    (pkgs.python38.withPackages (ps: [ps.automat]))
    (pkgs.python39.withPackages (ps: [ps.automat]))
  ];
in pkgs.mkShell {

  nativeBuildInputs = pythons ++ [ pkgs.which ];

  shellHook = ''
    echo primary python is $(python --version)

    for p in python2.7 python3.5 python3.6 python3.7 python3.8 python3.9 ; do
      echo
      echo Testing ''${p}
      virtualenv --python ''${p} --clear .venv
      source .venv/bin/activate
      python --version
      echo -n "import sqlite3 "
      python -c 'import sqlite3' && echo succeeded || echo failed
      echo -n "import automat "
      python -c 'import automat' && echo succeeded || echo failed
      deactivate && echo done
    done

    echo
    echo Testing python3.7 without specifying interpreter to virtualenv
    virtualenv --clear .venv
    source .venv/bin/activate
    python --version
    echo -n "import sqlite3 "
    python -c 'import sqlite3' && echo succeeded || echo failed
    echo -n "import automat "
    python -c 'import automat' && echo succeeded || echo failed
    deactivate && echo done
  '';
}

```
output
```
Testing python2.7
ValueError: source and destination is the same /nix/store/38kz3j1a87cq5y59k5w7k9yk4cqgc5b2-python-2.7.18/lib/python2.7/os.py
bash: .venv/bin/activate: No such file or directory
Python 3.7.7
import sqlite3 succeeded
import automat succeeded
deactivate: command not found

Testing python3.5
created virtual environment CPython3.5.9.final.0-64 in 814ms
  creator CPython3Posix(dest=/home/alab/ws/test-66366/.venv, clear=True, global=False)
  seeder FromAppData(download=False, pip=latest, setuptools=latest, wheel=latest, via=copy, app_data_dir=/home/alab/.local/share/virtualenv/seed-app-data/v1.0.1)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator,XonshActivator
Python 3.5.9
import sqlite3 succeeded
import automat Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: No module named 'automat'
failed
done

Testing python3.6
created virtual environment CPython3.6.10.final.0-64 in 1094ms
  creator CPython3Posix(dest=/home/alab/ws/test-66366/.venv, clear=True, global=False)
  seeder FromAppData(download=False, pip=latest, setuptools=latest, wheel=latest, via=copy, app_data_dir=/home/alab/.local/share/virtualenv/seed-app-data/v1.0.1)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator,XonshActivator
Python 3.6.10
import sqlite3 succeeded
import automat Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'automat'
failed
done

Testing python3.7
created virtual environment CPython3.7.7.final.0-64 in 248ms
  creator CPython3Posix(dest=/home/alab/ws/test-66366/.venv, clear=True, global=False)
  seeder FromAppData(download=False, pip=latest, setuptools=latest, wheel=latest, via=copy, app_data_dir=/home/alab/.local/share/virtualenv/seed-app-data/v1.0.1)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator,XonshActivator
Python 3.7.7
import sqlite3 succeeded
import automat Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'automat'
failed
done

Testing python3.8
created virtual environment CPython3.8.2.final.0-64 in 1335ms
  creator CPython3Posix(dest=/home/alab/ws/test-66366/.venv, clear=True, global=False)
  seeder FromAppData(download=False, pip=latest, setuptools=latest, wheel=latest, via=copy, app_data_dir=/home/alab/.local/share/virtualenv/seed-app-data/v1.0.1)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator,XonshActivator
Python 3.8.2
import sqlite3 succeeded
import automat Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'automat'
failed
done

Testing python3.9
created virtual environment CPython3.9.0.alpha.4-64 in 1645ms
  creator CPython3Posix(dest=/home/alab/ws/test-66366/.venv, clear=True, global=False)
  seeder FromAppData(download=False, pip=latest, setuptools=latest, wheel=latest, via=copy, app_data_dir=/home/alab/.local/share/virtualenv/seed-app-data/v1.0.1)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator,XonshActivator
Python 3.9.0a4
import sqlite3 succeeded
import automat Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'automat'
failed
done

Testing python3.7 without specifying interpreter to virtualenv
created virtual environment CPython3.7.7.final.0-64 in 257ms
  creator CPython3Posix(dest=/home/alab/ws/test-66366/.venv, clear=True, global=False)
  seeder FromAppData(download=False, pip=latest, setuptools=latest, wheel=latest, via=copy, app_data_dir=/home/alab/.local/share/virtualenv/seed-app-data/v1.0.1)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator,XonshActivator
Python 3.7.7
import sqlite3 succeeded
import automat Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'automat'
failed
done

```
