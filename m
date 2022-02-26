From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: init at 2022-02-25
Date: Sat, 26 Feb 2022 18:00:44 +0000
Message-ID: <161867.c1052389888@nixpkgs.nixlore.dev>
In-Reply-To: <161867@nixpkgs.nixlore.dev>
References: <161867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161867#issuecomment-1052389888
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What have you tried? Did you set `services.searx.package`?

When settings the package option I encounter this error in the nixos activation stage:
```
× searx.service - Searx server, the meta search engine.
     Loaded: loaded (/etc/systemd/system/searx.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Sat 2022-02-26 19:59:18 IST; 722ms ago
    Process: 255208 ExecStart=/nix/store/paaffxfixbs884lllbgnbh4dmccyh36k-searxng-unstable-2022-02-25/bin/searx-run (code=exited, status=1/FAILURE)
   Main PID: 255208 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 1.084s

Feb 26 19:59:17 pongo systemd[1]: Started Searx server, the meta search engine..
Feb 26 19:59:17 pongo searx-run[255208]: SEARXNG_SETTINGS_PATH uses value from SEARX_SETTINGS_PATH
Feb 26 19:59:18 pongo searx-run[255208]: 2022-02-26 19:59:18,505 ERROR:searx: git is not found, fallback to the default version
Feb 26 19:59:18 pongo searx-run[255208]: 2022-02-26 19:59:18,897 ERROR:searx.webapp: server.secret_key is not changed. Please use something else instead of ultrasecretkey.
Feb 26 19:59:18 pongo systemd[1]: searx.service: Main process exited, code=exited, status=1/FAILURE
Feb 26 19:59:18 pongo systemd[1]: searx.service: Failed with result 'exit-code'.
Feb 26 19:59:18 pongo systemd[1]: searx.service: Consumed 1.084s CPU time, no IP traffic.
warning: error(s) occurred while switching to the new configuration
```
