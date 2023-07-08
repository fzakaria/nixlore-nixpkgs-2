From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document non-interaction of `mkRenamedOptionModule` and `freeformType` or `attrsOf`
Date: Sat, 08 Jul 2023 14:15:27 +0000
Message-ID: <242288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242288
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

              I would guess that `mkRenamedOptionModule` doesn't work because the paths involved aren't actually options. Are you referring to this?

``error: evaluation aborted with the following error message: 'cannot find attribute `services.kubo.settings.Experimental.AcceleratedDHTClient''``

If it's not a true option, it's not guaranteed to exist, and `mkRenamedOptionModule` wouldn't be designed to deal with such a situation. Maybe we should have a `mkRenamedSettingModule` that works for attributes that may not exist? It won't be able to remove the attribute at the old location though (something `mkRenamedOptionModule` can't do either). So then it may have to be `mkRemovedSettingModule`? That way we force the user to remove or rename it. It'd be little more than an assertion though.

cc @infinisil

_Originally posted by @roberth in https://github.com/NixOS/nixpkgs/issues/241481#issuecomment-1627233672_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242288
