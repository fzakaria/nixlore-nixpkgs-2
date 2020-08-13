From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueberry: init at 1.3.9
Date: Thu, 13 Aug 2020 14:11:33 +0000
Message-ID: <94819.r466798453@nixpkgs.nixlore.dev>
In-Reply-To: <94819@nixpkgs.nixlore.dev>
References: <94819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94819#pullrequestreview-466798453
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tested this by running `nix-shell -p blueberry` and then running `blueberry`. It built ok, and the GUI loaded, but it kept outputting erros like this whenever I tried to do anything:
```
(blueberry.py:7813): com.linuxmint.blueberry-WARNING **: 14:33:19.022: Could not retrieve the BT adapter name with 'bt-adapter -i': Command '['timeout', '2s', 'bt-adapter', '-i']' returned non-zero exit status 127.
timeout: failed to run command ‘bt-adapter’: No such file or directory
```
`bt-adapter` is in the `bluez-tools` package. I don't think putting `bluez-tools` in `buildInputs` is sufficient to make its binaries accessible to blueberry at runtime. It looks like the `bt-adapter` binary is quite central to this application (as opposed to an optional dependency where it might make sense to leave it up to the user to provide it), so it probably should be there. I'm not 100% sure what the correct solution is (manual substitution of absolute path? propagatedBuildInputs?)
