From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre-web: TypeError: WSGIContainer.environ() missing 1 required positional argument: 'request'
Date: Mon, 04 Sep 2023 16:44:47 +0000
Message-ID: <253289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253289
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

calibre-web failed to start
```
[2023-09-05 00:33:50,876] ERROR {tornado.application:67} Uncaught exception
Traceback (most recent call last):
  File "/nix/store/ybq38vkqpd42lsr97vd4ywxg4l2qfgg6-python3.10-tornado-6.3.3/lib/python3.10/site-packages/>
    delegate.finish()
  File "/nix/store/ybq38vkqpd42lsr97vd4ywxg4l2qfgg6-python3.10-tornado-6.3.3/lib/python3.10/site-packages/>
    self.request_callback(self.request)
  File "/nix/store/13nb3hzaixsprivyhvzn92gb5w556qaa-calibre-web-0.6.20/lib/python3.10/site-packages/calibr>
    MyWSGIContainer.environ(request), start_response
  File "/nix/store/13nb3hzaixsprivyhvzn92gb5w556qaa-calibre-web-0.6.20/lib/python3.10/site-packages/calibr>
    environ = WSGIContainer.environ(request)
TypeError: WSGIContainer.environ() missing 1 required positional argument: 'request'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. nixos-rebuild switch
2. journalctl -u calibre-web

### Expected behavior

The service start successfully, and no error occurs.

### Screenshots
If applicable, add screenshots to help explain your problem.
```
$ jc -u calibre-web.service
9月 04 23:13:09 home-router systemd[1]: Starting Web app for browsing, reading and downloading eBooks stored in a Calibre database...
9月 04 23:13:19 home-router systemd[1]: Started Web app for browsing, reading and downloading eBooks stored in a Calibre database.
9月 04 23:13:24 home-router calibre-web[2447]: [2023-09-04 23:13:24,361]  INFO {cps:179} Starting Calibre Web...
9月 04 23:13:24 home-router calibre-web[2447]: [2023-09-04 23:13:24,592]  WARN {py.warnings:109} /nix/store/j6gahma9qixp8b5zjblpw4nj1wrv6790-python3.10-flask-limiter-3.3.>
9月 04 23:13:24 home-router calibre-web[2447]:   warnings.warn(
9月 04 23:13:25 home-router calibre-web[2447]: [2023-09-04 23:13:25,901]  INFO {apscheduler.scheduler:181} Scheduler started
9月 04 23:13:25 home-router calibre-web[2447]: [2023-09-04 23:13:25,904]  WARN {py.warnings:109} /nix/store/67a9f2zm9nbka7pc7v1nakf4bv3n2lbb-python3.10-apscheduler-3.10.4>
9月 04 23:13:25 home-router calibre-web[2447]:   return tzinfo.localize(dt)
9月 04 23:13:25 home-router calibre-web[2447]: [2023-09-04 23:13:25,904]  INFO {apscheduler.scheduler:895} Added job "end scheduled task" to job store "default"
9月 04 23:13:27 home-router calibre-web[2447]: [2023-09-04 23:13:27,411]  INFO {cps.server:231} Starting Tornado server on 127.0.0.1:8083
9月 05 00:17:40 home-router calibre-web[2447]: [2023-09-05 00:17:40,142] ERROR {tornado.application:67} Uncaught exception
9月 05 00:17:40 home-router calibre-web[2447]: Traceback (most recent call last):
9月 05 00:17:40 home-router calibre-web[2447]:   File "/nix/store/ybq38vkqpd42lsr97vd4ywxg4l2qfgg6-python3.10-tornado-6.3.3/lib/python3.10/site-packages/tornado/http1conn>
9月 05 00:17:40 home-router calibre-web[2447]:     delegate.finish()
9月 05 00:17:40 home-router calibre-web[2447]:   File "/nix/store/ybq38vkqpd42lsr97vd4ywxg4l2qfgg6-python3.10-tornado-6.3.3/lib/python3.10/site-packages/tornado/httpserve>
9月 05 00:17:40 home-router calibre-web[2447]:     self.request_callback(self.request)
9月 05 00:17:40 home-router calibre-web[2447]:   File "/nix/store/13nb3hzaixsprivyhvzn92gb5w556qaa-calibre-web-0.6.20/lib/python3.10/site-packages/calibreweb/cps/tornado_>
9月 05 00:17:40 home-router calibre-web[2447]:     MyWSGIContainer.environ(request), start_response
9月 05 00:17:40 home-router calibre-web[2447]:   File "/nix/store/13nb3hzaixsprivyhvzn92gb5w556qaa-calibre-web-0.6.20/lib/python3.10/site-packages/calibreweb/cps/tornado_>
9月 05 00:17:40 home-router calibre-web[2447]:     environ = WSGIContainer.environ(request)
9月 05 00:17:40 home-router calibre-web[2447]: TypeError: WSGIContainer.environ() missing 1 required positional argument: 'request'
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@pborzenkov

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.5.0, NixOS, 23.11 (Tapir), 23.11.20230830.e7f38be`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.17.0`
- nixpkgs: `/nix/store/jfji1id0l3xxy8mgph757dwyngsjaamr-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253289
