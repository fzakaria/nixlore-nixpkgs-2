From: "ruwey" <ruwey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nautilus: Wrap package and add plugins (and pythonPlugins?) derivation inputs
Date: Wed, 19 Jul 2023 18:24:53 +0000
Message-ID: <244396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244396
X-GitHub-Login: ruwey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, nautilus cannot detect extensions when installed as it looks for `NAUTILUS_4_EXTENSIONS_DIR`, a variable which is not defined. I propose that we wrap the Nautilus package with this env var set and use a `plugins` derivation input to list all of the packages that provide nautilus extensions. We could also add a `pythonPlugins` drv input. This has the downside of forcing the user to directly declare all nautilus extensions, an issue as currently extensions are automatically loaded if a package with them is installed.

See also #32817, #168651.

Happy to do this if it is wanted.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244396
