From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Re-enable database encryption, fixes SQLCipher
Date: Tue, 11 May 2021 21:20:53 +0000
Message-ID: <117555.c839181750@nixpkgs.nixlore.dev>
In-Reply-To: <117555@nixpkgs.nixlore.dev>
References: <117555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117555#issuecomment-839181750
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other relevant thing: I wanted to write a script to re-encrypt the DB automatically and avoid data loss. It doesn't work (hopefully only because the DB is still unencrypted) so don't run it but I'll drop it here so that we don't forget about it:
```python
#!/usr/bin/env nix-shell
#!nix-shell -i python3 -p python3 gnome3.zenity signal-desktop sqlcipher

import json
import os
import shlex
import sqlite3
import subprocess
import sys


DB_PATH = os.path.join(os.environ['HOME'], '.config/Signal/sql/db.sqlite')
DB_COPY = os.path.join(os.environ['HOME'], '.config/Signal/sql/db.tmp')
CONFIG_PATH = os.path.join(os.environ['HOME'], '.config/Signal/config.json')


def zenity_askyesno(title, text):
    args = [
        'zenity',
        '--question',
        '--title',
        shlex.quote(title),
        '--text',
        shlex.quote(text)
    ]
    return subprocess.run(args).returncode == 0


def start_signal():
    os.execvp('signal-desktop', ['signal-desktop'] + sys.argv[1:])


try:
    # Test if DB is encrypted:
    con = sqlite3.connect(f'file:{DB_PATH}?mode=ro', uri=True)
    cursor = con.cursor()
    cursor.execute("SELECT name FROM sqlite_master WHERE type='table';")
    con.close()
except:
    # DB is encrypted, everything ok:
    start_signal()


# DB is unencrypted!
answer = zenity_askyesno(
        "Error: Signal-Desktop database is not encrypted",
        "Should we try to fix this automatically?"
        + "You likely want to backup ~/.config/Signal/ first."
)
if not answer:
    answer = zenity_askyesno(
            "Launch Signal-Desktop",
            "DB is unencrypted, should we still launch Signal-Desktop?"
            + "Warning: This could result in data loss!"
    )
    if not answer:
        print('Aborted')
        sys.exit(0)
    start_signal()

# Re-encrypt the DB:
with open(CONFIG_PATH) as json_file:
    key = json.load(json_file)['key']
result = subprocess.run([
    'echo',
    'sqlcipher',
    DB_PATH,
    f"ATTACH DATABASE '{DB_COPY}' AS signal_db KEY \"x'{key}'\";"
    + " SELECT sqlcipher_export('signal_db');"
    + " DETACH DATABASE signal_db;"
]).returncode
if result != 0:
    print('DB encryption failed')
    sys.exit(1)
os.rename(DB_COPY, DB_PATH)
start_signal()
```
(Notes: I've used Zenity because I tested it on a Wayland-only setup and `tkinter` doesn't support that. Some other references:
- https://discuss.zetetic.net/t/how-to-encrypt-a-plaintext-sqlite-database-to-use-sqlcipher-and-avoid-file-is-encrypted-or-is-not-a-database-errors/868
- https://www.zetetic.net/sqlcipher/sqlcipher-api/
)

The code is pretty horrible (sorry!), if someone wants to suggest a better script that would also be welcome (though it is difficult to support all cases properly). Not sure if e.g. Bash would be better. Anyway, this isn't something that I'd like to push to Nixpkgs (obviously without the `nix-shell` hack) but maybe we should temporarily add it to the wrapper to help users avoid loosing their data.
