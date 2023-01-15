From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchzip won't override postFetch any longer which breaks many packages.
Date: Sun, 15 Jan 2023 06:18:00 +0000
Message-ID: <210832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210832
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Additional context
Commit 5a6a31e54ddaf59aa8e1c5e7e9b02623d4881c34 make postFetch as an alias of extraPostFetch, which won't override original postFetch scripts defined by fetchzip. 

Many packages such as fonts and themes use postFetch with unzip and install files to output dir. But with this commit, the zip is automatically unziped and unpacked files are moved to output automatically.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210832
