From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv crashes with scripts using luasocket
Date: Fri, 22 May 2020 07:04:19 +0000
Message-ID: <88584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88584
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When mpv is compiled with samba support, running mpv with a script that uses luasocket will trigger a segmentation fault. This happens because both luasocket and samba export symbols with the same name (such as `socket_listen` and `socket_create`). When the luasocket C code attempts to call its own functions, it will end up calling samba functions. This will obviously crash.

If I override mpv with `{ sambaSupport = false; }` it works ok, but I'm not sure if disabling samba support is desired.

**To Reproduce**
Steps to reproduce the behavior:
1. Create the following script and save it into `/tmp/script.lua`:
```lua
local socket = require("socket")
local server = socket.bind("0.0.0.0", 44444)
print("bind successful")
```
2. Run `nix-shell -p mpv`
3. Run `mpv /dev/null --script=/tmp/script.lua`

**Expected behavior**
A clear and concise description of what you expected to happen.

Running the previous command should produce the following output:
```
[script] bind successful
Failed to recognize file format.


Exiting... (Errors when loading file)
```

instead of crashing with a segmentation fault.

**Additional context**

* To test this bug it is required to use a nixpkgs version that has the commit a6dfaad92241ff299131d49d71c53ca4e6661e12. Otherwise, mpv won't be able to import luasocket.
* Samba support for mpv is enabled in Linux systems. Therefore, this issue doesn't exist in darwin systems.

**Notify maintainers**
@AndersonTorres @fpletz @globin @Ma27 @tadeokondrak 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.33, NixOS, 20.09pre222244.22a3bf9fb9e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- mpv
- luasocket
- samba
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88584
