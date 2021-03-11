From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/switch-to-configuration: don't try restart deleted sockets
Date: Thu, 11 Mar 2021 12:59:25 +0000
Message-ID: <115927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115927
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have some deployments where we can disable systemd socket for a service. 
In this case, switch-to-configuration will try to restart a systemd socket which unit no longer exist in the new configuration.
This patch fix this case, by checking that the socket still exists in the new configuration before trying to restart it.

Tested on nixos 20.09.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115927
base-commit: ee9b92ddf8734c48d554a920c038c1b569a72b74
