From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yubikey-manager: FileNotFoundError in ykman
Date: Fri, 10 Sep 2021 11:51:48 +0000
Message-ID: <137263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137263
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`ykman` crashes as is fails to find the path `/usr/bin/pkill`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p yubikey-manager`
2. `ykman info`

### Expected behavior
`ykman` shows some info

### Screenshots
```
[nix-shell:~/src/git.finf.uni-hannover.de/nixfiles]$ ykman info
Traceback (most recent call last):
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/pcsc/__init__.py", line 95, in _open_smartcard_connection
    return ScardSmartCardConnection(self.reader.createConnection())
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/pcsc/__init__.py", line 105, in __init__
    connection.connect()
  File "/nix/store/6b7rcb40vgmb6dsanv9kf7hrk1s4gmvc-python3.8-pyscard-2.0.0/lib/python3.8/site-packages/smartcard/CardConnectionDecorator.py", line 54, in connect
    self.component.connect(protocol, mode, disposition)
  File "/nix/store/6b7rcb40vgmb6dsanv9kf7hrk1s4gmvc-python3.8-pyscard-2.0.0/lib/python3.8/site-packages/smartcard/pcsc/PCSCCardConnection.py", line 123, in connect
    raise CardConnectionException(
smartcard.Exceptions.CardConnectionException: Unable to connect with protocol: T0 or T1. Sharing violation.

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/pcsc/__init__.py", line 128, in kill_scdaemon
    from win32com.client import GetObject
ModuleNotFoundError: No module named 'win32com'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/bin/.ykman-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/cli/__main__.py", line 367, in main
    cli(obj={})
  File "/nix/store/w2lz8sxq18ndi00hf2992p53jy1z16ml-python3.8-click-7.1.2/lib/python3.8/site-packages/click/core.py", line 829, in __call__
    return self.main(*args, **kwargs)
  File "/nix/store/w2lz8sxq18ndi00hf2992p53jy1z16ml-python3.8-click-7.1.2/lib/python3.8/site-packages/click/core.py", line 782, in main
    rv = self.invoke(ctx)
  File "/nix/store/w2lz8sxq18ndi00hf2992p53jy1z16ml-python3.8-click-7.1.2/lib/python3.8/site-packages/click/core.py", line 1259, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
  File "/nix/store/w2lz8sxq18ndi00hf2992p53jy1z16ml-python3.8-click-7.1.2/lib/python3.8/site-packages/click/core.py", line 1066, in invoke
    return ctx.invoke(self.callback, **ctx.params)
  File "/nix/store/w2lz8sxq18ndi00hf2992p53jy1z16ml-python3.8-click-7.1.2/lib/python3.8/site-packages/click/core.py", line 610, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/w2lz8sxq18ndi00hf2992p53jy1z16ml-python3.8-click-7.1.2/lib/python3.8/site-packages/click/decorators.py", line 21, in new_func
    return f(get_current_context(), *args, **kwargs)
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/cli/info.py", line 156, in info
    info = ctx.obj["info"]
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/cli/util.py", line 152, in __getitem__
    self.resolve()
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/cli/util.py", line 149, in resolve
    self._objects[k] = f()
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/cli/__main__.py", line 297, in <lambda>
    ctx.obj.add_resolver("conn", lambda: resolve()[0])
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/cli/__main__.py", line 291, in resolve
    resolve.items = _run_cmd_for_single(
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/cli/__main__.py", line 186, in _run_cmd_for_single
    return retrying_connect(None, connections, state=state)
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/cli/__main__.py", line 87, in retrying_connect
    return connect_to_device(serial, connections)
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/device.py", line 166, in connect_to_device
    conn = dev.open_connection(connection_type)
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/pcsc/__init__.py", line 87, in open_connection
    return self._open_smartcard_connection()
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/pcsc/__init__.py", line 97, in _open_smartcard_connection
    if kill_scdaemon():
  File "/nix/store/2dqm340p0zqzdvbl7hmdp6cf7qjw0rw9-python3.8-yubikey-manager-4.0.1/lib/python3.8/site-packages/ykman/pcsc/__init__.py", line 142, in kill_scdaemon
    return_code = subprocess.call(["/usr/bin/pkill", "-9", "scdaemon"])  # nosec
  File "/nix/store/32q6ryrb860sksdi1al5djg3pgcpq92l-python3-3.8.11/lib/python3.8/subprocess.py", line 340, in call
    with Popen(*popenargs, **kwargs) as p:
  File "/nix/store/32q6ryrb860sksdi1al5djg3pgcpq92l-python3-3.8.11/lib/python3.8/subprocess.py", line 858, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/32q6ryrb860sksdi1al5djg3pgcpq92l-python3-3.8.11/lib/python3.8/subprocess.py", line 1704, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: '/usr/bin/pkill'
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@benley @mic92

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.61, NixOS, 21.05.2987.fd6dba47199 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.2987.fd6dba47199"`
 - channels(naka): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: yubikey-manager
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137263
