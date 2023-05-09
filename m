From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy_1: init at 1.4.48
Date: Tue, 09 May 2023 22:59:34 +0000
Message-ID: <230967.r1419557249@nixpkgs.nixlore.dev>
In-Reply-To: <230967@nixpkgs.nixlore.dev>
References: <230967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230967#pullrequestreview-1419557249
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We cannot do this. Python packages propagate their dependencies recursively and there can only be one sqlalchemy in the package set, or else we'll run into conflicts, because there can only be one sqlalchemy in a PYTHONPATH.

Overrides like this are only possible for python applications, but not for libraries that propagate sqlalchemy.

```
pkgs/servers/home-assistant/default.nix
248:      sqlalchemy = super.sqlalchemy.overridePythonAttrs (oldAttrs: rec {

pkgs/applications/misc/privacyidea/default.nix
12:      sqlalchemy = super.sqlalchemy.overridePythonAttrs (oldAttrs: rec {

pkgs/servers/calibre-web/default.nix
11:      sqlalchemy = super.sqlalchemy.overridePythonAttrs (old: rec {

pkgs/applications/misc/pytrainer/default.nix
25:      sqlalchemy = super.sqlalchemy.overridePythonAttrs (old: rec {

pkgs/applications/networking/flexget/default.nix
9:      sqlalchemy = super.sqlalchemy.overridePythonAttrs (old: rec {

pkgs/development/tools/continuous-integration/buildbot/default.nix
8:      sqlalchemy = super.sqlalchemy.overridePythonAttrs (oldAttrs: rec {

pkgs/tools/backup/grab-site/default.nix
6:      sqlalchemy = super.sqlalchemy.overridePythonAttrs (oldAttrs: rec {

pkgs/tools/misc/ntfy/default.nix
20:      sqlalchemy = super.sqlalchemy.overridePythonAttrs (old: rec {

pkgs/tools/text/csvkit/default.nix
8:      sqlalchemy = super.sqlalchemy.overridePythonAttrs (oldAttrs: rec {

pkgs/tools/filesystems/ceph/default.nix
167:      sqlalchemy = super.sqlalchemy.overridePythonAttrs (oldAttrs: rec {
