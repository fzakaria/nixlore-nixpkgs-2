From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ansible-lint: 6.8.2 -> 6.8.4
Date: Fri, 28 Oct 2022 06:01:13 +0000
Message-ID: <198133.c1294501619@nixpkgs.nixlore.dev>
In-Reply-To: <198133@nixpkgs.nixlore.dev>
References: <198133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198133#issuecomment-1294501619
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this error intended?
```
[nix-shell:~/.cache/nixpkgs-review/pr-198133]$ ./results/ansible-lint/bin/ansible-lint --version
ansible-lint 6.8.4 using ansible 2.13.5
Traceback (most recent call last):
  File "/nix/store/cxwn4fhkjqmbpq3pz5yg9w4jdws3ia47-python3.9-ansible-lint-6.8.4/lib/python3.9/site-packages/ansiblelint/config.py", line 227, in guess_install_method
    from pip._internal.exceptions import UninstallationError
ModuleNotFoundError: No module named 'pip'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/m53ckw931j9cmxzvh0vl5b2ngfc2q325-python3.10-ansible-lint-6.8.4/bin/.ansible-lint-wrapped", line 9, in <module>
    sys.exit(_run_cli_entrypoint())
  File "/nix/store/cxwn4fhkjqmbpq3pz5yg9w4jdws3ia47-python3.9-ansible-lint-6.8.4/lib/python3.9/site-packages/ansiblelint/__main__.py", line 317, in _run_cli_entrypoint
    sys.exit(main(sys.argv))
  File "/nix/store/cxwn4fhkjqmbpq3pz5yg9w4jdws3ia47-python3.9-ansible-lint-6.8.4/lib/python3.9/site-packages/ansiblelint/__main__.py", line 190, in main
    console.print(get_version_warning())
  File "/nix/store/cxwn4fhkjqmbpq3pz5yg9w4jdws3ia47-python3.9-ansible-lint-6.8.4/lib/python3.9/site-packages/ansiblelint/config.py", line 288, in get_version_warning
    pip = guess_install_method()
  File "/nix/store/cxwn4fhkjqmbpq3pz5yg9w4jdws3ia47-python3.9-ansible-lint-6.8.4/lib/python3.9/site-packages/ansiblelint/config.py", line 239, in guess_install_method
    except (UninstallationError, AttributeError, ImportError) as exc:
UnboundLocalError: local variable 'UninstallationError' referenced before assignment
```
@sengaya
