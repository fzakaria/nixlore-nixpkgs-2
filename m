From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC: Move Apache modules to `lib/httpd/modules`
Date: Wed, 13 Oct 2021 19:02:30 +0000
Message-ID: <141554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141554
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that `mod_dnssd` pulls `apacheHttpd.dev` into closure because its `.debug_line` section is not stripped. Turns out it is because strip hook only strips files in [well-known FHS directories](https://github.com/NixOS/nixpkgs/blob/a6bff35d96b893f3b4ba378c7af086901493ae3a/pkgs/build-support/setup-hooks/strip.sh#L26).

Because of this and also making us more similar to other distros, I propose moving the modules to `lib/httpd/modules`

cc @lovek323 @peti @aanderse

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141554
