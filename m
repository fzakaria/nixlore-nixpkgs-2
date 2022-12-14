From: "Rakagami" <Rakagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Creating a venv environment within a python application with a shell.nix "freezes" the nix environment
Date: Wed, 14 Dec 2022 12:17:38 +0000
Message-ID: <206360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206360
X-GitHub-Login: Rakagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I have a python application for which I created a `shell.nix` that builds a python application with it and makes a shell with it with `pkgs.mkShell`. If I create (outside of the nix environment) a venv environment in the same directory as the python application and `shell.nix` file, this causes somehow the nix environment to "freeze". This means no changes I make to the python code/project is used by the built nix environment.

**Steps To Reproduce**

I have tested this on my machine that uses nix 2.11.0

I created a repository with a minimal example of this and instructions on how to reproduce this problem in the README.md:

https://github.com/Rakagami/nix_venv_example

I will write down the steps again here as follows:

1. Clone example repository and run these commands

```
❯ git clone git@github.com:Rakagami/nix_venv_example.git example_repo && cd example_repo
example_repo ❯ nix-shell --pure --run "example"
[... derivation building ...]
This is an Example!
example_repo ❯
```

2. Create a venv environment within the `example_repo`, 

```
example_repo ❯ python3 -m venv .venv && source .venv/bin/activate
example_repo (example_repo) ❯ pip install . && example
[... pip installing ...]
This is an Example!
example_repo (example_repo) ❯
```

3. Deactivate `example_repo` venv environment, change the example output and run nix-shell again

```
example_repo (example_repo) ❯ deactivate
example_repo ❯ sed -i "s/This is an Example/This is a changed Example/g" src/example.py
example_repo ❯ python3 -m venv .venv && source .venv/bin/activate
example_repo ❯ nix-shell --pure --run "example"
[... derivation building ...]
This is an Example!
example_repo ❯
```

Now we can see that the changes we now make on the python project do not get build in the nix environment.

**Expected behavior**

Expected behavior is that we see the output `This is a changed Example` at the end of the third step.

**`nix-env --version` output**

```
nix-env (Nix) 2.11.0
```

**Additional context**

I added some other details in the README.md which boils down to the same conclusion that the nix environment somehow got "frozen", where even by deleting the `src/example.py` entirely or deleting the `.venv` folder lead to the same result

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206360
