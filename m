From: "BentonEdmondson" <BentonEdmondson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Selenium `'geckodriver' executable needs to be in PATH.` while packaging a Python script
Date: Wed, 11 Aug 2021 20:35:11 +0000
Message-ID: <133541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133541
X-GitHub-Login: BentonEdmondson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm packaging https://github.com/inAudible-NG/audible-activator and getting
```console
[*] Player ID is 2jmj7l5rSw0yVb/vlWAYkK/YBwk=
Traceback (most recent call last):
  File "/nix/store/z1ag04k9kdp7x8975g1c9y8bp59s9v9i-python3-3.9.6-env/lib/python3.9/site-packages/selenium/webdriver/common/service.py", line 72, in start
    self.process = subprocess.Popen(cmd, env=self.env,
  File "/nix/store/81lwy2hfqj4c1943b1x8a0qsivjhdhw9-python3-3.9.6/lib/python3.9/subprocess.py", line 951, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/81lwy2hfqj4c1943b1x8a0qsivjhdhw9-python3-3.9.6/lib/python3.9/subprocess.py", line 1821, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'geckodriver'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/ll5x8n087fj96r6hgna504z0gg8msmrk-audible-activator-0.2/bin/audible-activator", line 202, in <module>
    fetch_activation_bytes(username, password, options)
  File "/nix/store/ll5x8n087fj96r6hgna504z0gg8msmrk-audible-activator-0.2/bin/audible-activator", line 77, in fetch_activation_bytes
    driver = webdriver.Firefox()
  File "/nix/store/z1ag04k9kdp7x8975g1c9y8bp59s9v9i-python3-3.9.6-env/lib/python3.9/site-packages/selenium/webdriver/firefox/webdriver.py", line 164, in __init__
    self.service.start()
  File "/nix/store/z1ag04k9kdp7x8975g1c9y8bp59s9v9i-python3-3.9.6-env/lib/python3.9/site-packages/selenium/webdriver/common/service.py", line 81, in start
    raise WebDriverException(
selenium.common.exceptions.WebDriverException: Message: 'geckodriver' executable needs to be in PATH
```
See https://github.com/BentonEdmondson/benpkgs/blob/main/packages/audible-activator/default.nix

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run github:BentonEdmondson/benpkgs#audible-activator -- -f --username test --password test`

### Expected behavior
No error

### Additional context
This is just a single executable script, not a Python module, so I'm just using `stdenv.mkDerivation` and patching shebangs. I assume some shell hook isn't being run or something.

### Notify maintainers
@jraygauthier

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.4, NixOS, 21.11.20210727.8ecc61c (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133541
