From: "fangjunzhou" <fangjunzhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb: unable to find support binaries directory on darwin
Date: Sat, 18 Jan 2025 05:41:55 +0000
Message-ID: <252838.c2599564631@nixpkgs.nixlore.dev>
In-Reply-To: <252838@nixpkgs.nixlore.dev>
References: <252838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-2599564631
X-GitHub-Login: fangjunzhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New issue: the default `$DEVELOPER_DIR` will be overridden by nix dev shell.
```bash
(base) ~/Documents/temp/lldb-env xcode-select -p
/Applications/Xcode.app/Contents/Developer
(base) ~/Documents/temp/lldb-env nix develop 
bash-5.2$ xcode-select -p
/nix/store/a6zrdpm5nmfz3y1f7pa8ka8w2r0cw4hc-apple-sdk-11.3
bash-5.2$ 
```
This will make `debugserver` under `/Applications/Xcode.app/Contents/Developer` no longer available. So setting `LLDB_DEBUGSERVER_PATH` manually is still the only way to get `lldb` working in a nix dev shell. I'm not sure if we should open a new issue to ask nix `lldb` maintainer to ship with `debugserver` for Darwin support.
