From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bpftrace: Pull tools into PATH
Date: Fri, 03 Jun 2022 22:15:43 +0000
Message-ID: <176158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176158
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bpftrace: Pull tools into PATH
    
The *.bt(8) tools are meant to be used as standalone scripts,
their synopsis demonstrates this 

Especially under NixOS, calling them via their absoloute path
in interactive shells is a huge pain, however.
    
Symlink them next to bpftrace(8) itself so they end up in `PATH`
but do not move them to avoid breaking existing setups that expect
them under share/tools/.
    
This goes in line with our bcc as well as Debian's bpftrace package.

@rvl @thoughtpolice @martined

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176158
base-commit: 33392fff69ebfdf5ba45eb179de914994b9b2596
