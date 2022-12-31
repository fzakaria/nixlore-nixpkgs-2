From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dina-font: fix encoding
Date: Sat, 31 Dec 2022 18:57:35 +0000
Message-ID: <208535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208535
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The provided BDF files are encoded as CP1252, but they claim to be ISO8859-1. This causes a few glyphs (like `œ`) to be unused (`œ` CP1252 = 0x9C = unused/unprintable ISO8859-1/Unicode).

Use fontforge to re-encode from CP1252 to Unicode, but keep doing the conversion with other tools because fontforge introduces spacing issues.

I've only tested the OTB variants.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208535
base-commit: f9a86d8f9b3861f1fcedc1eda3bce06472d7b8b7
