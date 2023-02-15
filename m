From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nginx: reload less often?
Date: Wed, 15 Feb 2023 15:05:52 +0000
Message-ID: <216487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216487
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is Nginx reloaded every time `acme-example.com.service` runs (daily on my system × number of certs), as opposed to when the certificate is actually renewed?

In other words, why do we need [this impenetrable pile of code](https://github.com/NixOS/nixpkgs/blob/2b54954fdb4a25c6f9cf80cfd36c43e4c4577c0b/nixos/modules/services/web-servers/nginx/default.nix#L1086-L1112) instead of just [`reloadServices = [ "nginx.service" ];`](https://nixos.org/manual/nixos/unstable/options.html#opt-security.acme.certs._name_.reloadServices) a couple lines below?

cc @NixOS/acme

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216487
