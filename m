From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 3's mimetypes module is broken on NixOS
Date: Sun, 21 Feb 2021 13:35:52 +0000
Message-ID: <113901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113901
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Bug description

Python 3 provides a `mimetypes` module to interact with the system's MIME types database.  This seems broken on NixOS, where it fails to recognise many common formats.

#### Reproduction instructions

1. Clone [mat2]'s git repository; the issue isn't confined to mat2, and it was convenient to use its test fixtures to reproduce the bug.
2. Run the following test script
```python3
import mimetypes
from pathlib import Path

for file in (Path.cwd() / 'mat2' / 'tests' / 'data').iterdir():
    ty, _ = mimetypes.guess_type(file)
    if ty is None:
        print(f"'{file}' not recognised")
```

[mat2]: https://0xacab.org/jvoisin/mat2/

#### Expected behavior

No output, as everything is recognised, like on other distributions (I tested on Debian bullseye).

#### Actual behaviour

```
'/tmp/tmp.eldqIS77YO/mat2/tests/data/weird_producer.odt' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/revision.odt' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/revision.docx' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/office_revision_session_ids.docx' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/no_content_types.docx' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/narrated_powerpoint_presentation.pptx' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/malformed_content_types.docx' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/embedded_corrupted.odt' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/embedded_corrupted.docx' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/embedded.odt' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/embedded.docx' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/dirty_with_nsid.docx' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/dirty.wmv' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/dirty.torrent' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/dirty.ogg' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/dirty.odt' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/dirty.odg' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/dirty.odf' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/dirty.flac' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/dirty.epub' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/dirty.docx' not recognised
'/tmp/tmp.eldqIS77YO/mat2/tests/data/broken_xml_content_types.docx' not recognised
```

#### Additional context

Ran into this issue while packaging `mat2`, see #112413.

#### Notify maintainers

@FRidh 

#### Metadata
```yaml
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.94, NixOS, 21.03pre267696.fab6fcdceb2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(nicoo): `"home-manager"`
 - channels(root): `"nixos-21.03pre267696.fab6fcdceb2, nixpkgs-20.09pre239808.ddfa2216701"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- python27
- python36
- python37
- python38
- python39
- python310
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113901
