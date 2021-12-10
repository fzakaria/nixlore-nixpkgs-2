From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx fails during "nixos-rebuild switch"
Date: Fri, 10 Dec 2021 12:40:43 +0000
Message-ID: <150050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150050
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use nginx on `nixos-unstable` to server the mailman web interface. The only configuration I did (in addition to what mailman configures) is:

~~~

nginx.virtualHosts."lists.cryp.to".enableACME = true;
nginx.virtualHosts."lists.cryp.to".forceSSL = true;
~~~

Now, everything works fine, but during `nixos-rebuild switch` it get the following errors:

~~~
Dec 10 13:29:46 neo systemd[1]: Starting nginx-config-reload.service...
Dec 10 13:29:46 neo systemd[1]: Reloading Nginx Web Server...
Dec 10 13:29:46 neo systemd[23447]: Failed to create destination mount point node '/run/systemd/unit-root/tmp': No such file or directory
Dec 10 13:29:46 neo systemd[23447]: Failed to mount /tmp/systemd-private-e98f6111ca464ce0991c805f0bbb097e-nginx.service-SVPkDL/tmp to /run/systemd/unit-root/tmp: No such file or directory
Dec 10 13:29:46 neo systemd[23447]: nginx.service: Failed to set up mount namespacing: /run/systemd/unit-root/tmp: No such file or directory
Dec 10 13:29:46 neo systemd[23447]: nginx.service: Failed at step NAMESPACE spawning /nix/store/ry13jha9c1dxga8g7k2mjx3r4nq4wmj9-nginx-1.20.2/bin/nginx: No such file or directory
Dec 10 13:29:46 neo systemd[1]: nginx.service: Control process exited, code=exited, status=226/NAMESPACE
Dec 10 13:29:46 neo systemd[1]: Reload failed for Nginx Web Server.
~~~

Is this a known problem?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150050
