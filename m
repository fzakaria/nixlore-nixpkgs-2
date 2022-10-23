From: "archer-65" <archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.dbus-next fails to build
Date: Sun, 23 Oct 2022 18:51:42 +0000
Message-ID: <197408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197408
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Try building `qtile-0.22.1`

### Build log
```
error: builder for '/nix/store/ymnmr0kr6v2gwwc5rcyv39311gidw9rp-python3.10-dbus-next-0.2.3.drv' failed with exit code 1;
       last 10 log lines:
       > dbus_next/proxy_object.py              134     24    82%
       > dbus_next/service.py                   282     17    94%
       > dbus_next/signature.py                 258     50    81%
       > dbus_next/validators.py                 66      6    91%
       > --------------------------------------------------------
       > TOTAL                                 2835    600    79%
       >
       > =========================== short test summary info ============================
       > FAILED test/test_tcp_address.py::test_tcp_connection_with_forwarding - Assert...
       > ============ 1 failed, 73 passed, 7 skipped, 1 deselected in 1.99s =============
       For full logs, run 'nix log /nix/store/ymnmr0kr6v2gwwc5rcyv39311gidw9rp-python3.10-dbus-next-0.2.3.drv'.
error: 1 dependencies of derivation '/nix/store/xf1nfx10frcqjxl0vyfapnqd5vdb6gp1-python3.10-qtile-0.22.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g3qz7qqf64vmz78dgdxg5lifgbg3zyra-qtile-0.22.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/adrwnbiqcvdm63wfi8siy9m1101s47pl-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jqpzadgg7dd0wclx0l3njv0pcc0zvqp0-xsession.drv' failed to build
error: 1 dependencies of derivation '/nix/store/61fid3r582xhqj9fl98praqi9g2x15jl-nixos-system-quietfrost-22.11.20221022.95aeaf8.drv' failed to build
```
### Details
```
=================================== FAILURES ===================================
_____________________ test_tcp_connection_with_forwarding ______________________

event_loop = <_UnixSelectorEventLoop running=False closed=False debug=False>

    @pytest.mark.asyncio
    async def test_tcp_connection_with_forwarding(event_loop):
        closables = []
        host = '127.0.0.1'
        port = '55556'

        addr_info = parse_address(os.environ.get('DBUS_SESSION_BUS_ADDRESS'))
        assert addr_info
>       assert 'abstract' in addr_info[0][1]
E       AssertionError: assert 'abstract' in {'guid': '7af5804b347fbb67d5e05b5363558be6', 'path': '/tmp/dbus-FiRdGeuhNS'}

test/test_tcp_address.py:18: AssertionError
```
### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.0, NixOS, 22.11 (Raccoon), 22.11.20221012.f634d42`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197408
