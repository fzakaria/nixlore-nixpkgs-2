From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome.nixos-gsettings-overrides: Ensure the settings are not overwritten
Date: Fri, 21 Oct 2022 09:50:56 +0000
Message-ID: <197051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197051
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://github.com/NixOS/nixpkgs/commit/1d4bddaed58c23fbfb4df0bf80d5ffd6803a6a34 started copying override files from packages into the schema for compilation. `gsettings-desktop-schemas` package contains `remove-backgrounds.gschema.override` which is later in the alphabet than `nixos-defaults.gschema.override` so it would take precedence over the values from the GNOME NixOS module, causing the background to not be set, among other things.

Let’s rename the override file coming from the module to be applied last.

Noticed in #197029

###### Things done

- [x] Verified it works in VM.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/197051
base-commit: 64d5a730cf16b6cd2c0a8f7e0238cc09d93f1f8b
