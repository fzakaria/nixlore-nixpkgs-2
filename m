From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: store pinned metadata.json as plain text
Date: Sat, 12 Dec 2026 20:17:13 +0000
Message-ID: <599905.c7659094707@nixpkgs.nixlore.dev>
In-Reply-To: <599905@nixpkgs.nixlore.dev>
References: <599905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599905#issuecomment-7659094707
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not remember why we base64-encoded it in the first place but we might be able to just store the redirect URLs now:

You're right. Here's a fun script to run (from nixpkgs root) to see this fix in action: it prints out each time a `(uuid, version)` hash changed by date.

```python
import json, subprocess
f = "pkgs/desktops/gnome/extensions/extensions.json"
git = lambda *a: subprocess.check_output(["git", *a], text=True)
prev = None
for line in git("log", "--first-parent", "--reverse", "--date=short", "--format=%ad %h", "--since=2021-05-01", "master", "--", f).splitlines():
    cur = {(e["uuid"], v["version"]): v["sha256"] for e in json.loads(git("show", line.split()[1] + ":" + f)) for v in e["shell_version_map"].values()}
    if prev:
        common = cur.keys() & prev.keys()
        print(line, sum(cur[k] != prev[k] for k in common), "of", len(common), "hashes changed")
    prev = cur
```

Moving to just URLs is definitely the better option as this is all just about reducing the size of the extensions.json file (and removing the metadata entirely is even better than storing it in text). I'll test something out and make a new PR.
