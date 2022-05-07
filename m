From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wrapFirefox: handle binary wrappers
Date: Sat, 07 May 2022 18:16:13 +0000
Message-ID: <171985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171985
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/pull/171497#issuecomment-1119832996

We can't just edit binary wrappers in place because of a length mismatch, so we have to parse the generating `makeCWrapper` call out of the binary, extract wrapper arguments from it and add them to the Firefox wrapper.

All these contortions are needed because Firefox looks for its runtime in argv0, so the proper argv0 needs to be set by wrappers to always point to the "final" runtime. I think this could be avoided by wrapping `/lib/$libName/firefox` instead of `/bin/firefox`, and I'd like to look into that in the future, but for now I'm just fixing the immediate problem.

Tested by running `firefox-bin` with and without `extraPrefs`, both on staging-next and nixos-unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171985
base-commit: 84277e82a52989bb68aa9408aff6ed18ad2064c3
