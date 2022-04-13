From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] syncplay: Allow disabling GUI
Date: Wed, 13 Apr 2022 21:56:19 +0000
Message-ID: <168551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168551
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Introduces a no-GUI version of syncplay.

The GUI brings a huge closure size with it, about 1.64GB, or 90.5% of
the total. Turning the GUI off brings the closure size down to just
177MB, which is much nicer for small servers

I also removed the explicit `shiboken2` dependency, it's not needed.

Relevant are syncplays [`requirements.txt`](https://github.com/Syncplay/syncplay/blob/master/requirements.txt) and [`requirements_gui.txt`](https://github.com/Syncplay/syncplay/blob/master/requirements_gui.txt) files, which now match the Nix builds for the two versions.

Ping @Enzime @solson 

###### Things done

- [x] Built both versions and tested that a syncplay server without GUI works and that a syncplay client with GUI can connect to it and play a video

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168551
base-commit: 6826bc67ffb00f62696f2464a57b47d7f4b52414
