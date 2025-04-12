From: "auspham" <auspham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gns3-server Docker resources missing execute permission
Date: Sat, 12 Apr 2025 09:30:40 +0000
Message-ID: <252569.c2798756587@nixpkgs.nixlore.dev>
In-Reply-To: <252569@nixpkgs.nixlore.dev>
References: <252569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252569#issuecomment-2798756587
X-GitHub-Login: auspham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having this same issue here, looks like asyncio does not have permission to execute docker?


```
2025-04-12 19:29:47 ERROR route.py:221 Node error detected: DockerError
Traceback (most recent call last):
  File "/nix/store/wfv9m3vbysd032lhxs60wb96mp8wq1zq-gns3-server-2.2.50/lib/python3.12/site-packages/gns3server/compute/docker/docker_vm.py", line 602, in _fix_permissions
    process = await asyncio.subprocess.create_subprocess_exec(
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dzi9r3xn0ny4l4gwnyqpncljq40pdk6f-python3-3.12.8/lib/python3.12/asyncio/subprocess.py", line 224, in create_subprocess_exec
    transport, protocol = await loop.subprocess_exec(
                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dzi9r3xn0ny4l4gwnyqpncljq40pdk6f-python3-3.12.8/lib/python3.12/asyncio/base_events.py", line 1749, in subprocess_exec
    transport = await self._make_subprocess_transport(
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dzi9r3xn0ny4l4gwnyqpncljq40pdk6f-python3-3.12.8/lib/python3.12/asyncio/unix_events.py", line 211, in _make_subprocess_transport
    transp = _UnixSubprocessTransport(self, protocol, args, shell,
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dzi9r3xn0ny4l4gwnyqpncljq40pdk6f-python3-3.12.8/lib/python3.12/asyncio/base_subprocess.py", line 36, in __init__
    self._start(args=args, shell=shell, stdin=stdin, stdout=stdout,
  File "/nix/store/dzi9r3xn0ny4l4gwnyqpncljq40pdk6f-python3-3.12.8/lib/python3.12/asyncio/unix_events.py", line 820, in _start
    self._proc = subprocess.Popen(
                 ^^^^^^^^^^^^^^^^^
  File "/nix/store/dzi9r3xn0ny4l4gwnyqpncljq40pdk6f-python3-3.12.8/lib/python3.12/subprocess.py", line 1026, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/dzi9r3xn0ny4l4gwnyqpncljq40pdk6f-python3-3.12.8/lib/python3.12/subprocess.py", line 1955, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'docker'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/wfv9m3vbysd032lhxs60wb96mp8wq1zq-gns3-server-2.2.50/lib/python3.12/site-packages/gns3server/web/route.py", line 200, in control_schema
    await func(request, response)
  File "/nix/store/wfv9m3vbysd032lhxs60wb96mp8wq1zq-gns3-server-2.2.50/lib/python3.12/site-packages/gns3server/handlers/api/compute/docker_handler.py", line 107, in stop
    await container.stop()
  File "/nix/store/wfv9m3vbysd032lhxs60wb96mp8wq1zq-gns3-server-2.2.50/lib/python3.12/site-packages/gns3server/compute/docker/docker_vm.py", line 834, in stop
    await self._fix_permissions()
  File "/nix/store/wfv9m3vbysd032lhxs60wb96mp8wq1zq-gns3-server-2.2.50/lib/python3.12/site-packages/gns3server/compute/docker/docker_vm.py", line 618, in _fix_permissions
    raise DockerError("Could not fix permissions for {}: {}".format(volume, e))
```
