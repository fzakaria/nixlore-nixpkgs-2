From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: init at 2.3.1
Date: Tue, 26 Apr 2022 18:24:16 +0000
Message-ID: <169645.c1110115502@nixpkgs.nixlore.dev>
In-Reply-To: <169645@nixpkgs.nixlore.dev>
References: <169645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169645#issuecomment-1110115502
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a runtime bug, probably caused by the patching we're doing with `substituteInPlace`.

At runtime, we should not get `Failed to parse URL:` when running like this:
```
user: matthew swordfish in 192.168.3.4 nixpkgs on  mc/yubihsm [$] took 9s 
❯ nix run github:matthewcroughan/nixpkgs/mc/yubihsm#yubihsm-shell
Using default connector URL: http://127.0.0.1:12345
yubihsm> debug all
Debug messages enabled
yubihsm> connect
[LIB - INF 19:22:51.631525] yubihsm.c:4158 (yh_init_connector): Loading http backend
[LIB - INF 19:22:51.631920] yubihsm_libusb.c:61 (backend_create): backend_create
[LIB - INF 19:22:51.634154] yubihsm_usb.c:48 (backend_connect): backend_connect
[LIB - ERR 19:22:51.634160] yubihsm_usb.c:57 (backend_connect): Failed to parse URL: 'http://127.0.0.1:12345/connector/api'
[LIB - ERR 19:22:51.634162] yubihsm.c:4195 (yh_connect): Failed when connecting: Connector operation failed
Failed connecting 'http://127.0.0.1:12345': Connector operation failed
[LIB - INF 19:22:51.634168] yubihsm_usb.c:75 (backend_disconnect): backend_disconnect
[LIB - INF 19:22:51.634219] yubihsm_usb.c:130 (backend_cleanup): backend_cleanup
yubihsm> 
```

Instead, we should get "connection refused", like this, which is what happens with the Ubuntu binaries:
```
[LIB - INF 17:49:50.116657] yubihsm.c:4158 (yh_init_connector): Loading http backend
[LIB - INF 17:49:50.152443] yubihsm_curl.c:87 (backend_create): backend_create
[LIB - INF 17:49:50.152494] yubihsm_curl.c:92 (backend_connect): backend_connect
[LIB - INF 17:49:50.152499] yubihsm_curl.c:99 (backend_connect): Trying to connect to http://127.0.0.1:12345/connector/status
[LIB - ERR 17:49:50.152699] yubihsm_curl.c:120 (backend_connect): Failure when connecting: 'Failed to connect to 127.0.0.1 port 12345: Connection refused'
[LIB - ERR 17:49:50.152779] yubihsm.c:4195 (yh_connect): Failed when connecting: Unable to find a suitable connector
Failed connecting 'http://127.0.0.1:12345/': Unable to find a suitable connector
[LIB - INF 17:49:50.152795] yubihsm_curl.c:152 (backend_disconnect): backend_disconnect
[LIB - INF 17:49:50.152869] yubihsm_curl.c:214 (backend_cleanup): backend_cleanup
```
