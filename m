From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: ensure pipewire is only enabled with wayland & webrtc
Date: Tue, 06 Oct 2020 21:10:57 +0000
Message-ID: <99902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99902
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This ensures that we aren't applying any of the experiemental pipewire
patches when the dependencies aren't enabled. As of now pipewire only
works with wayland and webrtc. If either of them are not activated we
can't build with pipewireSupport and we should not.

This is the follow-up to the changes I added to #99692.


###### Things done

- [X] built `firefox` with pipewire and without, ensured that wayland & webrtc must be on for eval to succeed

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99902
base-commit: e7ebd6be80d80000ea9efb62c589a827ba4c22dc
