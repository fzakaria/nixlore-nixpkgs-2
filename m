From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.httpbin: 0.6.2 -> 0.7.0
Date: Mon, 30 Nov 2020 00:07:19 +0000
Message-ID: <105348.c735480048@nixpkgs.nixlore.dev>
In-Reply-To: <105348@nixpkgs.nixlore.dev>
References: <105348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105348#issuecomment-735480048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105348` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python37Packages.qasm2image
- python38Packages.qasm2image

  8 packages failed to build:

- http-prompt
- httpie
- nvchecker (python38Packages.nvchecker)
- python37Packages.nvchecker
- python37Packages.qiskit
- python37Packages.qiskit-ibmq-provider
- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider

  16 packages built:

- azure-cli
- lexicon
- papis (python38Packages.papis)
- python37Packages.duecredit
- python37Packages.habanero
- python37Packages.httpbin
- python37Packages.knack
- python37Packages.papis
- python37Packages.pytest-httpbin
- python37Packages.vcrpy
- python38Packages.duecredit
- python38Packages.habanero
- python38Packages.httpbin
- python38Packages.knack
- python38Packages.pytest-httpbin
- python38Packages.vcrpy

httpie: tests fail with a lot of similar messages
```
_________________ ERROR at setup of test_unicode_raw_json_item _________________                                                                                                            Traceback (most recent call last):                                                                                                                                                            File "/nix/store/j83nfnx2wm6n7ykqgcg2j2nnlgdpx1yy-python3.8-pytest-httpbin-1.0.0/lib/python3.8/site-packages/pytest_httpbin/plugin.py", line 8, in httpbin                                    server = serve.Server(application=httpbin_app)                                                                                                                                            File "/nix/store/j83nfnx2wm6n7ykqgcg2j2nnlgdpx1yy-python3.8-pytest-httpbin-1.0.0/lib/python3.8/site-packages/pytest_httpbin/serve.py", line 91, in __init__                                   self._server = make_server(                                                                                                                                                               File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/wsgiref/simple_server.py", line 154, in make_server                                                             server = server_class((host, port), handler_class)                                                                                                                                        File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__                                                                         self.server_bind()                                                                                                                                                                        File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/wsgiref/simple_server.py", line 50, in server_bind                                                              HTTPServer.server_bind(self)                                                                                                                                                              File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind                                                                       socketserver.TCPServer.server_bind(self)                                                                                                                                                  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind                                                                      self.socket.bind(self.server_address)                                                                                                                                                   PermissionError: [Errno 1] Operation not permitted
```
![image](https://user-images.githubusercontent.com/7258858/100557726-40081500-32ab-11eb-84d8-5171d24010d4.png)

They should be disabled on darwin.

nvchecker fails with darwin sandbox, too:
```                                                                                                                                                                                     self = <wsgiref.simple_server.WSGIServer object at 0x108ec9310>                                                                                                                                                                                                                                                                                                                             def server_bind(self):                                                                                                                                                                          """Called by constructor to bind the socket.                                                                                                                                                                                                                                                                                                                                            May be overridden.                                                                                                                                                                                                                                                                                                                                                                      """                                                                                                                                                                                         if self.allow_reuse_address:                                                                                                                                                                    self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)                                                                                                               >       self.socket.bind(self.server_address)                                                                                                                                               E       PermissionError: [Errno 1] Operation not permitted                                                                                                                                                                                                                                                                                                                              /nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py:466: PermissionError                                                                                _______________ ERROR at setup of test_regex_httpbin_user_agent ________________ 
```
![image](https://user-images.githubusercontent.com/7258858/100557719-38487080-32ab-11eb-9ccc-54b45dbd8d91.png)

python37Packages.qiskit:
```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: qiskit.providers.ibmq
/nix/store/nv6ac07scf57z3r8j1gl7lggq2qablrg-python3.7-qiskit-terra-0.15.1/lib/python3.7/site-packages/qiskit/__init__.py:65: RuntimeWarning: Could not import the Aer provider from the qiskit-aer package. Install qiskit-aer or check your installation.
  RuntimeWarning)
Matplotlib created a temporary config/cache directory at /private/tmp/nix-build-python3.7-qiskit-ibmq-provider-0.8.0.drv-0/matplotlib-hnpx42mm because the default path (/homeless-shelter/.matplotlib) is not a writable directory; it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
pytestCheckPhase
Executing pytestCheckPhase
...
                        raise OSError(err.errno, 'error while attempting '                                                                                                                                                        'to bind on address %r: %s'                                                                                                                           >                                     % (sa, err.strerror.lower())) from None                                                                                                               E                                     PermissionError: [Errno 1] error while attempting to bind on address ('127.0.0.1', 8765): operation not permitted

/nix/store/hbr78fgz9jsgd6a6x4x9rkr5i9kn6jjc-python3-3.7.9/lib/python3.7/asyncio/base_events.py:1389: PermissionError
```
