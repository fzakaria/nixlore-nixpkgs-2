From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: displaycal-3.8.9.3 depends on broken python2.7-Pillow-6.2.2
Date: Thu, 27 May 2021 15:04:48 +0000
Message-ID: <124590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124590
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`displaycal` is broken, because its dependency 'python27-Pillow` has been marked as insecure. To fix that, we need to upgrade `displaycal` to use python3 or we have to find some kind of patch for the old `Pillow` version:

~~~
$ nix-build --no-out-link -A displaycal
error: Package ‘python2.7-Pillow-6.2.2’ in /home/simons/src/nixpkgs/pkgs/development/python-modules/pillow/6.nix:19 is marked as insecure, refusing to evaluate.
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124590
