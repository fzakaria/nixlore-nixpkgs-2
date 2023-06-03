From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: taskserver-init: Fix permissions / allow to configure permissions for `nixos-taskserver` generated client certificates
Date: Sat, 03 Jun 2023 21:16:00 +0000
Message-ID: <235833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235833
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I today I spawned a machine with `services.taskserver.enable = true;` and satisfyingly the `/var/lib/taskserver` directory was generated with all of the certificates etc that taskwarrior needs, including the clients' certificates.

I noticed that the users' keys located at `/var/lib/taskserver/keys/<org-name>/<user-name>/` are owned by root with read only permissions for the root user alone. No matter what are `cfg.user` and `cfg.group`. I'd like to enable the group `syncthing` read those client keys, as well as the `ca.cert` file so that I can configure a client easily. Thankfully the `syncthing` group _can_ read the `ca.cert` file, but not the client keys.

The manual indeed explains that the command:
```
ssh server nixos-taskserver user export my-company alice | sh
```
Could be used to get those keys, but I'd like to use syncthing for that to automate the process even further.

I got a bit lost while reading the `helper-tool.py`. Specifically, I'm not sure why does `certtool_cmd` always works in the following umask:

https://github.com/NixOS/nixpkgs/blob/fc6855d83a2c37dafa75298d3b968dfd0cd89597/nixos/modules/services/misc/taskserver/helper-tool.py#L81-L93

I mean, ~why not~ - a solution is suggested in https://github.com/NixOS/nixpkgs/pull/235847 .

A word of comment will be appreciated. cc @aszlig .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235833
