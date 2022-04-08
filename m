From: "blackgnezdo" <blackgnezdo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache beam GCP would be awesome to have
Date: Fri, 08 Apr 2022 19:00:54 +0000
Message-ID: <167913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167913
X-GitHub-Login: blackgnezdo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

I was happy to find that [apache beam is already packaged](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/apache-beam/default.nix). Sadly, trying to run an example quickly resulted in a missing runtime dependency:
```
 ❯ nix-channel --add https://nixos.org/channels/nixpkgs-unstable unstable
 ❯ nix-channel --update
 ❯ nix-shell -p '(import <unstable> {}).python39Packages.apache-beam'
 
[nix-shell:~]$ python3 ~/beam/examples/wordcount.py --output /tmp/x

/nix/store/v264lg3apzdj0zpc4xb6zg29a17mcxnw-python3.9-apache-beam-2.35.0/lib/python3.9/site-packages/apache_beam/__init__.py:79: UserWarning: This version of Apache Beam has not been sufficiently tested on Python 3.9. You may encounter bugs or missing features.
  warnings.warn(
INFO:root:Missing pipeline option (runner). Executing pipeline using the default runner: DirectRunner.
Traceback (most recent call last):
  File "/home/gnezdo/beam/examples/wordcount.py", line 94, in <module>
    run()
  File "/home/gnezdo/beam/examples/wordcount.py", line 73, in run
    lines = p | 'Read' >> ReadFromText(known_args.input)
  File "/nix/store/v264lg3apzdj0zpc4xb6zg29a17mcxnw-python3.9-apache-beam-2.35.0/lib/python3.9/site-packages/apache_beam/io/textio.py", line 666, in __init__
    self._source = self._source_class(
  File "/nix/store/v264lg3apzdj0zpc4xb6zg29a17mcxnw-python3.9-apache-beam-2.35.0/lib/python3.9/site-packages/apache_beam/io/textio.py", line 128, in __init__
    super().__init__(
  File "/nix/store/v264lg3apzdj0zpc4xb6zg29a17mcxnw-python3.9-apache-beam-2.35.0/lib/python3.9/site-packages/apache_beam/io/filebasedsource.py", line 124, in __init__
    self._validate()
  File "/nix/store/v264lg3apzdj0zpc4xb6zg29a17mcxnw-python3.9-apache-beam-2.35.0/lib/python3.9/site-packages/apache_beam/options/value_provider.py", line 193, in _f
    return fnc(self, *args, **kwargs)
  File "/nix/store/v264lg3apzdj0zpc4xb6zg29a17mcxnw-python3.9-apache-beam-2.35.0/lib/python3.9/site-packages/apache_beam/io/filebasedsource.py", line 185, in _validate
    match_result = FileSystems.match([pattern], limits=[1])[0]
  File "/nix/store/v264lg3apzdj0zpc4xb6zg29a17mcxnw-python3.9-apache-beam-2.35.0/lib/python3.9/site-packages/apache_beam/io/filesystems.py", line 203, in match
    filesystem = FileSystems.get_filesystem(patterns[0])
  File "/nix/store/v264lg3apzdj0zpc4xb6zg29a17mcxnw-python3.9-apache-beam-2.35.0/lib/python3.9/site-packages/apache_beam/io/filesystems.py", line 103, in get_filesystem
    raise ValueError(
ValueError: Unable to get filesystem from specified path, please use the correct path or ensure the required dependency is installed, e.g., pip install apache-beam[gcp]. Path specified: gs://dataflow-samples/shakespeare/kinglear.txt
```
Some place else `pip install apache-beam[gcp]` would suffice, but this is clearly not a Nix way.

**Metadata**

* homepage URL: https://beam.apache.org/
* source URL:
* license: apache
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167913
