From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [tor-browser] Proxy server refusing connections
Date: Sun, 05 Mar 2023 21:29:35 +0000
Message-ID: <219750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219750
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When you try to connect to the Tor network using the Tor browser you get the error message

![Tor error](https://user-images.githubusercontent.com/38804798/222985085-41f1a663-faca-4175-8e9e-943a1a876117.png)

When you try to visit a website after being shown the big red error message your get the error message

![tor_proxy error](https://user-images.githubusercontent.com/38804798/222985219-693da2a5-284d-4e89-b15b-b5df9bf212d1.png)

This problem appeared between one and two weeks ago. [Elserjo on the Discourse forum reported this issue eight days ago](https://discourse.nixos.org/t/tor-browser-crash/25799); can't find an existing Nixpkgs issue.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the Tor browser from Nixpkgs
2. Start the Tor browser
3. Click on `Connect`
4. Read error message
5. Try to go to a website

### Expected behavior

When clicking on `Connect` the browser should connect to the Tor network and be able to browse.

### Screenshots

### Additional context

#### Troubleshooting

The [Tor project has a troubleshooting guide on their website](https://tb-manual.torproject.org/troubleshooting/).

1. The browsers says that it can detect my internet connection.

![troubleshooting](https://user-images.githubusercontent.com/38804798/222985771-0b5bb82b-2f85-46fe-a058-d8c0e6569153.png)

2. The Tor logs doesn't seem to indicate any problems (from what I can interpret)
```
2023-03-05 20:53:12.260 [NOTICE] New control connection opened.
2023-03-05 20:53:12.260 [NOTICE] New control connection opened.
2023-03-05 20:53:12.266 [NOTICE] DisableNetwork is set. Tor will not make or accept non-control network connections. Shutting down all existing connections.
2023-03-05 20:53:13.209 [NOTICE] Opening Socks listener on /run/user/1000/Tor/socks.socket
2023-03-05 20:53:13.210 [NOTICE] Opened Socks listener connection (ready) on /run/user/1000/Tor/socks.socket
2023-03-05 20:53:13.281 [NOTICE] Bootstrapped 5% (conn): Connecting to a relay
2023-03-05 20:53:13.300 [NOTICE] Bootstrapped 10% (conn_done): Connected to a relay
2023-03-05 20:53:13.365 [NOTICE] Bootstrapped 14% (handshake): Handshaking with a relay
2023-03-05 20:53:13.500 [NOTICE] Bootstrapped 15% (handshake_done): Handshake with a relay done
2023-03-05 20:53:13.502 [NOTICE] Bootstrapped 75% (enough_dirinfo): Loaded enough directory info to build circuits
2023-03-05 20:53:13.505 [NOTICE] Bootstrapped 90% (ap_handshake_done): Handshake finished with a relay to build circuits
2023-03-05 20:53:13.507 [NOTICE] Bootstrapped 95% (circuit_create): Establishing a Tor circuit
2023-03-05 20:53:14.818 [NOTICE] Bootstrapped 100% (done): Done
2023-03-05 20:53:14.997 [NOTICE] New control connection opened.
2023-03-05 20:53:26.299 [NOTICE] New control connection opened.
```
I live in Sweden and this issue has appeared both when I've connected to the internet using my home connection (Sunet) and when I've connected over a VPN. I.e. no fuckery by an oppressive government.

The timeline match up-ish with when #217407 would have become available in the binary caches. Unsure if the error appeared before or after updating around that time.

After checking the original PR I see that this problem was noticed, but a workaround was applied. Doesn't seem to work for me :-/

The `network.proxy.socks` value is `127.0.0.1` for me. I'm using root  on tmpfs, and nothing under `/run` is persistently saved between boots.

![network proxy socks](https://user-images.githubusercontent.com/38804798/222986955-a0f8bf1e-7a5f-4126-891e-8b59883fd661.png)

### Notify maintainers

@offline @matejc @thoughtpolice @joachifm @hax404 @KarlJoad

@panicgh and @SuperSandro2000 because you seem to have actually researched the problem.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.95, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
The system is fully up-to-date as of 2023-03-05 22:15 CEST.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219750
