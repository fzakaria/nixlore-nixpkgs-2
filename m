From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Caddy module + ACME integration gives more permissions than desired
Date: Sat, 05 Mar 2022 20:00:43 +0000
Message-ID: <162924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162924
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Apologies for the terrible issue title.)

Currently, the Caddy module [runs with the `acme` group as a supplemental group](https://github.com/NixOS/nixpkgs/blob/737b8e22a85e589cf0bd5187eae5f65679e1b588/nixos/modules/services/web-servers/caddy/default.nix#L311) if any ACME certs are used.

This may be undesirable for some users from a security standpoint, as it would provide the Caddy service access to all certificates.

Additionally, I believe it breaks the assertions added in b52607f43b11319edb716d65bbecbfdbf2f5b92b (which is totally my bad).

I think we should make Caddy (and the other web servers) set their SupplementalGroups to include all the used certificate's (`useACMEHost` only probably, not ones created by the module directly) groups (and not the `acme` group), and remove the assertions surrounding this

cc @aanderse @m1cr0man for thoughts

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162924
