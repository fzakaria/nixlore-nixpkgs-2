From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixops: Fix build by disabling the libvirt backend
Date: Wed, 17 Feb 2021 19:45:09 +0000
Message-ID: <112407.c780805858@nixpkgs.nixlore.dev>
In-Reply-To: <112407@nixpkgs.nixlore.dev>
References: <112407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112407#issuecomment-780805858
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason it tries to import libvirt, even so we don't use it in [nix-community](https://github.com/nix-community/infra/blob/master/deployment.nix)
```
[nix-shell:~/git/infra]$ ./deploy
Traceback (most recent call last):
  File "/nix/store/6yf9ysc1k9bpiwfcpkw5gfy7hy15sr7d-nixops-1.7/bin/..nixops-wrapped-wrapped", line 5, in <module>
    from nixops import deployment
  File "/nix/store/vby2ym4vfwapvikwms26l1i7y6b8m0hg-nixops-1.7/lib/python2.7/site-packages/nixops/deployment.py", line 1281, in <module>
    _load_modules_from("backends")
  File "/nix/store/vby2ym4vfwapvikwms26l1i7y6b8m0hg-nixops-1.7/lib/python2.7/site-packages/nixops/deployment.py", line 1279, in _load_modules_from
    importlib.import_module("nixops." + dir + "." + module[:-3])
  File "/nix/store/yws041px65cq9l9s03jv3hv18wwkfmaz-python-2.7.18/lib/python2.7/importlib/__init__.py", line 37, in import_module
    __import__(name)
  File "/nix/store/vby2ym4vfwapvikwms26l1i7y6b8m0hg-nixops-1.7/lib/python2.7/site-packages/nixops/backends/libvirtd.py", line 11, in <module>
    import libvirt
ImportError: No module named libvirt
Traceback (most recent call last):
  File "/nix/store/6yf9ysc1k9bpiwfcpkw5gfy7hy15sr7d-nixops-1.7/bin/..nixops-wrapped-wrapped", line 5, in <module>
    from nixops import deployment
  File "/nix/store/vby2ym4vfwapvikwms26l1i7y6b8m0hg-nixops-1.7/lib/python2.7/site-packages/nixops/deployment.py", line 1281, in <module>
    _load_modules_from("backends")
  File "/nix/store/vby2ym4vfwapvikwms26l1i7y6b8m0hg-nixops-1.7/lib/python2.7/site-packages/nixops/deployment.py", line 1279, in _load_modules_from
    importlib.import_module("nixops." + dir + "." + module[:-3])
  File "/nix/store/yws041px65cq9l9s03jv3hv18wwkfmaz-python-2.7.18/lib/python2.7/importlib/__init__.py", line 37, in import_module
    __import__(name)
  File "/nix/store/vby2ym4vfwapvikwms26l1i7y6b8m0hg-nixops-1.7/lib/python2.7/site-packages/nixops/backends/libvirtd.py", line 11, in <module>
    import libvirt
ImportError: No module named libvirt
```
