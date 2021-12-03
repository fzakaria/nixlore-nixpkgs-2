From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package-request: WARP Desktop Client
Date: Fri, 03 Dec 2021 17:39:34 +0000
Message-ID: <148395.c985706494@nixpkgs.nixlore.dev>
In-Reply-To: <148395@nixpkgs.nixlore.dev>
References: <148395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148395#issuecomment-985706494
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon running `./result/bin/warp-cli register` as per the instructions given in https://developers.cloudflare.com/warp-client/get-started/linux I get the error:
```
Unable to connect to CloudflareWARP daemon. Maybe the daemon is not running, or is connected to another process?
```
After googling I find that we also need to enable the warp-svc service [[1](https://community.cloudflare.com/t/solved-cloudflare-warp-daemon-error-when-register-the-client/281977)] but on running `sudo ./result/bin/warp-svc` I get this log
```
2021-12-03T17:16:33.934Z DEBUG urt::rt: MicroRT::spawn: <unknown> on WARP main thread
2021-12-03T17:16:33.934Z DEBUG urt::rt: MicroRT::spawn: <unknown> on WARP main thread
2021-12-03T17:16:33.934Z DEBUG warp::warp_service: Version: 2021.10.0
2021-12-03T17:16:33.934Z DEBUG warp::settings: Loading settings from file "/var/lib/cloudflare-warp/settings.json"
2021-12-03T17:16:33.934Z ERROR warp::settings: Os { code: 2, kind: NotFound, message: "No such file or directory" }
2021-12-03T17:16:33.934Z DEBUG warp::warp_service: Settings: Always On: false; Switch Locked: false; Mode: Warp; Cloudflare for Families: Off; Disabled for WiFi: false; Disabled for Ethernet: false; Enable DNS logging: false; Fallback domains:;   intranet;   internal;   private;   localdomain;   domain;   lan;   home;   host;   corp;   local;   localhost;   home.arpa;   invalid;   test; Teams Registration by Daemon: false
2021-12-03T17:16:33.936Z DEBUG warp::warp_service: System DNS resolvers: [1.1.1.1, 1.0.0.1, 2606:4700:4700::1111, 2606:4700:4700::1001]
2021-12-03T17:16:33.936Z  INFO warp_net::ipc: Bound ipc socket name="cloudflare-warp/warp_service" path="/run/cloudflare-warp/warp_service"
2021-12-03T17:16:33.936Z  INFO warp::warp_service: Warp IPC listening on "cloudflare-warp/warp_service"
2021-12-03T17:16:33.936Z  INFO warp::warp_service: Updating MDM config.
2021-12-03T17:16:33.936Z DEBUG warp::warp_service: No configuration file
2021-12-03T17:16:33.936Z  INFO warp::warp_service: No settings changed
2021-12-03T17:16:33.938Z DEBUG warp::warp_service::ipc_handlers: Sending IPC status update: Registration missing
2021-12-03T17:16:33.938Z DEBUG warp::warp_service::ipc_handlers: Ipc response: 0; Status: Registration missing
```
It tries to look for a settings.json file in the `/var/lib/cloudflare-warp` directory but is unable to find that. After running `./result/bin/warp-cli register` it writes those config files to the `/var/lib/cloudflare-warp` directory and it seems to work since running `curl https://www.cloudflare.com/cdn-cgi/trace/` shows that `warp=on`.

A nice addition would be that since this has a systemd service this would become very convenient to use if packaged as a NixOS module.

Thanks @WolfangAukang!
