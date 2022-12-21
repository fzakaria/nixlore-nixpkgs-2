From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] doc,nixos/doc: minor cleanups
Date: Wed, 21 Dec 2022 21:57:48 +0000
Message-ID: <207150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207150
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove backslashes left over from the conversion from DocBook. For example, `it's` in the original DocBook would have been converted to `it\'s` in CommonMark to avoid triggering the "smart" typography mode that would turn it into `it’s`. Whether we want actually smart quotes or not in the manual is another question.
  Those were done with a bulk `sed -i` and then manually inspected to avoid breaking code snippets.
- Bump the channel in the `md-to-db` shebang, which bumps Pandoc, which fixes https://github.com/NixOS/nixpkgs/issues/125511, except it doesn't actually change anything because the DocBook → HTML conversion [also loses information](https://github.com/docbook/xslt10-stylesheets/issues/251)...

By the way, why aren't we calling `md-to-db` automatically in the derivation? Committing generated files seems like a bad idea, and this would avoid the concerns of https://github.com/NixOS/nixpkgs/pull/168598. EDIT: found some backlog: https://github.com/NixOS/nixpkgs/issues/63513 https://github.com/NixOS/nixpkgs/pull/106847#issuecomment-744475018 https://github.com/NixOS/nixpkgs/issues/175586#issuecomment-1141999771

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207150
base-commit: 89992f5549b4e446e4958cf37dbd1ab8747dd4cf
