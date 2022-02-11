From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package: ilua, nice interactive Lua (as a Jupyter kernel)
Date: Fri, 11 Feb 2022 15:14:39 +0000
Message-ID: <148008.c1036319496@nixpkgs.nixlore.dev>
In-Reply-To: <148008@nixpkgs.nixlore.dev>
References: <148008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148008#issuecomment-1036319496
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've found out I pushed the same code I indicated in this issue, but the issue is that as ilua can work as both module and application, I forgot to change the `buildPythonApplication` part into `buildPythonPackage`. Doing the fix locally, I can confirm the package works on NixOS by doing the following:

Based on [this shell configuration](https://github.com/bear5-lab/nixroot/blob/5b8d5a9382db048133479a87a61bccae8d69f03d/shells/jupyterWith/customized_shell.nix), I created the following:
```
{ pkgs ? import /my/path/to/local/nixpkgs/. {}, pythonPackages ? pkgs.python39Packages }:

let
  kernels = with pythonPackages; [
    # Let's add some kernels and then add ilua
    ansible-kernel
    jupyter-c-kernel
    ilua
  ];

in pkgs.mkShell {
    buildInputs = with pythonPackages; [
        jupyterlab
        numpy
        scipy
        matplotlib
    ] ++ kernels;

    shellHook = ''
      # kernels
      export JUPYTER_PATH="${pkgs.lib.concatMapStringsSep ":" (p: "${p}/share/jupyter/") kernels}"
      echo Lets do some python
      alias start="jupyter lab"
    '';
}
```

To confirm kernels are being listed, I've run:
```
$ jupyter kernelspec list
Available kernels:
  python3    /nix/store/afbd98zbvpdhr8x5b0wjny38n5irdf3c-python3.9-ipykernel-6.7.0/lib/python3.9/site-packages/ipykernel/resources
  ansible    /nix/store/gcvii7fj0vx4l19zlqdcnqjwkqgjbpql-python3.9-ansible-kernel-0.9.0/share/jupyter/kernels/ansible
  lua        /nix/store/qv90ssricwhma8w6r07bha1ch0qynvky-python3.9-ilua-0.2.1/share/jupyter/kernels/lua
```

So, I started running a it on Jupyter to see if the kernel works as intended, using the examples on the main repo:
![image](https://user-images.githubusercontent.com/8378365/153616491-f1b2e5b9-f037-4051-87df-73d61fb337af.png)

The only thing is that if I use ilua CLI, I crash with this [issue](https://github.com/guysv/ilua/issues/20), but it seems related to jupyter. And indeed, the reporter is also using Jupyter console 6.4.0, like on my case:

```
[nix-shell:~/Projektujo/Python/test]$ ilua
Jupyter console 6.4.0

ILua 0.2.1
In [1]: print"test"/nix/store/zfp7k8dx1pp9wrzw1v7nqcbhxl4y0bqb-python3.9-jupyter_console-6.4.0/lib/python3.9/site-
packages/jupyter_console/ptshell.py:852: RuntimeWarning: coroutine 'ZMQSocketChannel.msg_ready' was never awaited
  while self.client.iopub_channel.msg_ready():
RuntimeWarning: Enable tracemalloc to get the object allocation traceback

Unhandled exception in event loop:
  File "/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/lib/python3.9/asyncio/events.py", line 80, in _
run
    self._context.run(self._callback, *self._args)
  File "/nix/store/rjkj4f8flxglmb0al71xfzkl4pc6zxva-python3.9-prompt-toolkit-3.0.24/lib/python3.9/site-packages/pr
ompt_toolkit/input/vt100.py", line 170, in callback_wrapper
    callback()
  File "/nix/store/rjkj4f8flxglmb0al71xfzkl4pc6zxva-python3.9-prompt-toolkit-3.0.24/lib/python3.9/site-packages/pr
ompt_toolkit/application/application.py", line 690, in read_from_input
    self.key_processor.process_keys()
  File "/nix/store/rjkj4f8flxglmb0al71xfzkl4pc6zxva-python3.9-prompt-toolkit-3.0.24/lib/python3.9/site-packages/pr
ompt_toolkit/key_binding/key_processor.py", line 271, in process_keys
    self._process_coroutine.send(key_press)
  File "/nix/store/rjkj4f8flxglmb0al71xfzkl4pc6zxva-python3.9-prompt-toolkit-3.0.24/lib/python3.9/site-packages/pr
ompt_toolkit/key_binding/key_processor.py", line 186, in _process
    self._call_handler(matches[-1], key_sequence=buffer[:])
  File "/nix/store/rjkj4f8flxglmb0al71xfzkl4pc6zxva-python3.9-prompt-toolkit-3.0.24/lib/python3.9/site-packages/pr
ompt_toolkit/key_binding/key_processor.py", line 321, in _call_handler
    handler.call(event)
  File "/nix/store/rjkj4f8flxglmb0al71xfzkl4pc6zxva-python3.9-prompt-toolkit-3.0.24/lib/python3.9/site-packages/pr
ompt_toolkit/key_binding/key_bindings.py", line 124, in call
    result = self.handler(event)
  File "/nix/store/zfp7k8dx1pp9wrzw1v7nqcbhxl4y0bqb-python3.9-jupyter_console-6.4.0/lib/python3.9/site-packages/ju
pyter_console/ptshell.py", line 475, in _
    self.handle_iopub()
  File "/nix/store/zfp7k8dx1pp9wrzw1v7nqcbhxl4y0bqb-python3.9-jupyter_console-6.4.0/lib/python3.9/site-packages/ju
pyter_console/ptshell.py", line 854, in handle_iopub
    msg_type = sub_msg['header']['msg_type']

Exception 'coroutine' object is not subscriptable
Press ENTER to continue...
```

I will post the fix today.
