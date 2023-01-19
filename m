From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: use of `type` in setup.sh caused conflict with ruby gem build script.
Date: Thu, 19 Jan 2023 23:05:18 +0000
Message-ID: <211671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211671
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
ruby gem script uses the env variable `type` for specifying the source is "gem",  "git" or "url".. 
see [this code](https://github.com/NixOS/nixpkgs/blob/a4f710e8584dea15a801b75a03abc400bec6c683/pkgs/development/ruby-modules/gem/default.nix#L161)
However [this line](https://github.com/NixOS/nixpkgs/blob/a4f710e8584dea15a801b75a03abc400bec6c683/pkgs/stdenv/generic/setup.sh#L223) seems to override the variable (which seems to be introduced [here](https://github.com/NixOS/nixpkgs/commit/11c3127e38dafdf95ca71a85b1591a29b67e0c09) 

We should use different name for such global variables for both ruby side and stdenv side. 
and looks like `type` in setup.sh can be declared as local.

cc: @Artturin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211671
