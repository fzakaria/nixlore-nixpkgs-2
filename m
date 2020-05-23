From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: pythonPackages.virtualenv: 16.7.9 -> 20.0.21 fix #66366
Date: Sat, 23 May 2020 10:32:23 +0000
Message-ID: <88613.rc429534611@nixpkgs.nixlore.dev>
In-Reply-To: <88613.rc429526968@nixpkgs.nixlore.dev>
References: <88613@nixpkgs.nixlore.dev> <88613.rc429526968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88613#discussion_r429534611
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

running non-interactively with a testsetup i found the second comment of the patch
>A sitecustomize.py is created in the virtualenv which makes libraries
from the python specified by the --python argument available to the
virtualenv. For example, this makes readline and sqlite3 available
when a wrapped python is specified. If no --python argument is passed,
it will only add the path to the python used when building
`virtualenv`, which is the unwrapped python, so sqlite3 won't be
available.

no longer holds true.

at least this is what i get from running `nix-shell --pure` with
shell.nix
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  pythons = [
    (pkgs.python37.withPackages (ps: [ps.virtualenv]))
    pkgs.python35
    pkgs.python36
    pkgs.python38
    pkgs.python39
    pkgs.python27
  ];
in pkgs.mkShell {

  nativeBuildInputs = pythons;

  shellHook = ''
    echo primary python is $(python --version)

    for p in python3.5 python3.6 python3.8 python3.9 python2.7 ; do
      virtualenv --python ''${p} --clear .venv
      source .venv/bin/activate
      python --version
      python -c 'import sqlite3' && deactivate &&  echo done
    done

    virtualenv --clear .venv
    source .venv/bin/activate
    python --version
    python -c 'import sqlite3' && deactivate &&  echo done

  '';
}
```
output
```
primary python is Python 3.7.7
created virtual environment CPython3.5.9.final.0-64 in 677ms
  creator CPython3Posix(dest=/home/alab/ws/test-66366/.venv, clear=True, global=False)
  seeder FromAppData(download=False, pip=latest, setuptools=latest, wheel=latest, via=copy, app_data_dir=/home/alab/.local/share/virtualenv/seed-app-data/v1.0.1)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator,XonshActivator
Python 3.5.9
done
created virtual environment CPython3.6.10.final.0-64 in 861ms
  creator CPython3Posix(dest=/home/alab/ws/test-66366/.venv, clear=True, global=False)
  seeder FromAppData(download=False, pip=latest, setuptools=latest, wheel=latest, via=copy, app_data_dir=/home/alab/.local/share/virtualenv/seed-app-data/v1.0.1)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator,XonshActivator
Python 3.6.10
done
created virtual environment CPython3.8.2.final.0-64 in 1044ms
  creator CPython3Posix(dest=/home/alab/ws/test-66366/.venv, clear=True, global=False)
  seeder FromAppData(download=False, pip=latest, setuptools=latest, wheel=latest, via=copy, app_data_dir=/home/alab/.local/share/virtualenv/seed-app-data/v1.0.1)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator,XonshActivator
Python 3.8.2
done
created virtual environment CPython3.9.0.alpha.4-64 in 1204ms
  creator CPython3Posix(dest=/home/alab/ws/test-66366/.venv, clear=True, global=False)
  seeder FromAppData(download=False, pip=latest, setuptools=latest, wheel=latest, via=copy, app_data_dir=/home/alab/.local/share/virtualenv/seed-app-data/v1.0.1)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator,XonshActivator
Python 3.9.0a4
done
created virtual environment CPython2.7.18.final.0-64 in 816ms
  creator CPython2Posix(dest=/home/alab/ws/test-66366/.venv, clear=True, global=False)
  seeder FromAppData(download=False, pip=latest, setuptools=latest, wheel=latest, via=copy, app_data_dir=/home/alab/.local/share/virtualenv/seed-app-data/v1.0.1)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator
Python 2.7.18
done
created virtual environment CPython3.7.7.final.0-64 in 257ms
  creator CPython3Posix(dest=/home/alab/ws/test-66366/.venv, clear=True, global=False)
  seeder FromAppData(download=False, pip=latest, setuptools=latest, wheel=latest, via=copy, app_data_dir=/home/alab/.local/share/virtualenv/seed-app-data/v1.0.1)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator,XonshActivator
Python 3.7.7
done
```
the first comment of the patch
> Without this patch `virtualenv --python=python2.7 .` fails with an
error because it notices that the python readline.so is not in the
same path as python2.7. I assume this is to avoid copying the wrong
file on systems where it is possible to find incompatible libraries by
accident. Adding "/nix/store" to the prefix fixes this problem.

still holds true, i will investigate how to overcome this
