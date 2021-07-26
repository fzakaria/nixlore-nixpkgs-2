From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Pin zeroconf dependency to 0.31
Date: Mon, 26 Jul 2021 08:20:13 +0000
Message-ID: <131477.c886485676@nixpkgs.nixlore.dev>
In-Reply-To: <131477@nixpkgs.nixlore.dev>
References: <131477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131477#issuecomment-886485676
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review errored because the version in nixpkgs is out of date. i submitted a pr that updates it

i tried using fetchpatch and updating to 5.23.0
```nix
    (fetchpatch {
      url = "https://github.com/kovidgoyal/calibre/commit/4f9e83e6426483b6cc0929c61f9207c33c573fec.patch";
      sha256 = "0bk0547xb609han6jfymzw65lvz56pr5hhllslxzqij1pid3nmfr";
    })
```
but
```
calibre, version 5.23.0
ERROR: Bad database location: Bad database location '/home/artturin/Calibre Library'. Will start with  a new, empty calibre library

Traceback (most recent call last):
  File "/nix/store/qcg6wngqxc70vw6km1x7lw57qvdg6vk7-calibre-5.23.0/lib/calibre/calibre/gui2/main.py", line 329, in initialize_db
    db = LibraryDatabase(self.library_path)
  File "/nix/store/qcg6wngqxc70vw6km1x7lw57qvdg6vk7-calibre-5.23.0/lib/calibre/calibre/db/legacy.py", line 188, in __init__
    backend = self.backend = create_backend(library_path, default_prefs=default_prefs,
  File "/nix/store/qcg6wngqxc70vw6km1x7lw57qvdg6vk7-calibre-5.23.0/lib/calibre/calibre/db/legacy.py", line 45, in create_backend
    return DB(library_path, default_prefs=default_prefs,
  File "/nix/store/qcg6wngqxc70vw6km1x7lw57qvdg6vk7-calibre-5.23.0/lib/calibre/calibre/db/backend.py", line 463, in __init__
    if self.user_version == 0:
  File "/nix/store/qcg6wngqxc70vw6km1x7lw57qvdg6vk7-calibre-5.23.0/lib/calibre/calibre/db/backend.py", line 1214, in user_version
    return self.conn.get('pragma user_version;', all=False)
  File "/nix/store/qcg6wngqxc70vw6km1x7lw57qvdg6vk7-calibre-5.23.0/lib/calibre/calibre/db/backend.py", line 927, in conn
    self._conn = Connection(self.dbpath)
  File "/nix/store/qcg6wngqxc70vw6km1x7lw57qvdg6vk7-calibre-5.23.0/lib/calibre/calibre/db/backend.py", line 342, in __init__
    plugins.load_apsw_extension(self, 'sqlite_extension')
  File "/nix/store/qcg6wngqxc70vw6km1x7lw57qvdg6vk7-calibre-5.23.0/lib/calibre/calibre/constants.py", line 325, in load_apsw_extension
    conn.enableloadextension(True)
AttributeError: 'Connection' object has no attribute 'enableloadextension'
```
