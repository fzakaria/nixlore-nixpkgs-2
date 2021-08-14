From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prosody lacks ACME integration, requiring manual reload to avoid expired certificates
Date: Sat, 14 Aug 2021 08:07:04 +0000
Message-ID: <133904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133904
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In contrast to other server services like `nginx`, `prosody` lacks explicit ACME integration, and thus systemd dependencies that restart/reload it when the LetsEncrypt certificates are renewed.

As a result, all clients connected to Prosody fail to connect due to certificate expiry after 3 months.

I think we should add these systemd dependencies as an option, or even better, just `enableACME = true` that frees the user from managing certificates, like `nginx`.

---

CC @fpletz @globin @ninjatrappeur as `prosody` package maintainers
CC @mmilata @sshisk @brainrape @flosse  as prosody service contributors

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133904
