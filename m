From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] botamusique: init at unstable-2021-01-02
Date: Sat, 13 Feb 2021 07:02:28 +0000
Message-ID: <112972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112972
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This packages [botamusique](https://github.com/azlux/botamusique), a bot to play YouTube, radio, local music and more on Mumble.

This was a bit tricky to package. Some notes on that:
- pymumble is updated to the latest version. However I had to adjust it slightly for pycryptodome compatibility (which is what nixpkgs uses for pycrypto), see https://github.com/azlux/pymumble/pull/99. I have included this as a patch for now
- botamusique isn't a proper python package, it doesn't have a setup.py, see https://github.com/azlux/botamusique/issues/113. So I had to manually wrap its entrypoint script with a python that has all the dependencies, and then create a `botamusique` binary alias for it.
- botamusique has a web frontend, which uses webpack to generate static artifacts. Webpack is based on nodejs, so I used node2nix to generate the dependencies and build the artifacts, mostly as shown [here](https://github.com/svanderburg/node2nix#using-the-nodejs-environment-in-other-nix-derivations). This is only needed at build time.
- For the web frontend, it also uses jinja to instantiate html templates for different languages. So this is also done at build time.
- I made two Nix-specific patches so that it works a little better.
- The most recent stable release has some problems with template path resolving, which is only fixed in master. So I'm using the unstable version now.
- Finally, I added an `updateScript` so that the package can be updated easily in the future.

###### Things done

- [x] Verified that it works with a file `configuration.ini` containing
  ```ini
  [server]
  host = <your-mumble-server>

  [bot]
  volume = 1
  tmp_folder = /tmp/botamusique/

  [webinterface]
  enabled = True
  ```
  Then running
  ```
  $ botamusique --config configuration.ini
  ```
  - [x] Commands work, e.g. `!help` and `!url <youtube-url>`
  - [x] Web interface works, can upload, shuffle, etc. from it
- [x] Verified that the update script works

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112972
base-commit: 9677d30d773021b9237e8130f5ba2879bf954354
