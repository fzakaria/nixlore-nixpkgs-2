From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] kakoune: find plugins with GitHub's search API
Date: Tue, 30 Mar 2021 20:28:21 +0000
Message-ID: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Adding plugins to Kakoune and Vim has been a manual and slow going process in nixpkgs, and many are still missing. This is probably because the plugins need to be added manually.

This PR introduces a new argument to the _update.py_ script, `--search|-s`, which takes advantage of GitHub's REST API to find plugins by topic. Specifically, `topic:{editor.name} topic:plugin` are used because they are listed on Kakoune's [official plugin page](https://kakoune.org/plugins.html).

As an added bonus, since Kakoune shares Vim's update script, this could also be used to find and add plugins for Vim. Vim may require additional tweaking and has not been fully tested so this PR only focuses on using the feature to update Kakoune's plugins for now. An additional PR will be opened in the future to address usage for Vim.

###### Changes
Besides the new argument, a new blocklist file is also passed to the `Editor` class. This file is meant to help filter out plugins from the search which don't work properly with _update.py_, are false positives, or exist elsewhere in nixpkgs (such as kak-lsp). Only the repo name is needed for the list (not the owner). These blocked plugins can still be added manually at a later time.

###### Things done

- [x] add `--search` arg to _update.py_
- [x] update plugins using the new functionality
- [ ] add documentation for new argument
- [ ] briefly test each new plugin to ensure functionality

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118109
base-commit: 56a18909eea8dafd37543e3d9316e76325173ab6
