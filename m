From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] protobuf: 3.21.2 -> 3.21.5
Date: Mon, 08 Aug 2022 22:29:46 +0000
Message-ID: <185733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185733
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* protobuf: 3.21.2 -> 3.21.5
* python310Packages.protobuf: 3.19.4 -> 4.21.5

Pending:
* Pick and add some downstream packages to tests. Suggestions of good picks are welcomed.
  * python310Packages.grpcio-tools
    - netdata
    - or-tools (version is outdated)
  * sysdig
  * arrow-cpp
  * protoc-gen-rust
* `python310Packages.protobuf` now needs an update script because version cannot be inferred anymore as it is now. Makes sense to wait for next release to figure out the pattern upstream is going to use for this.
* Fix downstream breakage

Testing done:
* Success
  - protoc-gen-rust
  - python310Packages.grpcio-tools
  - netdata
* Failure
  - or-tools is failing. (also version is outdated)
  - arrow-cpp
      > The following tests FAILED:
      >         54 - arrow-flight-test (Failed)
  - **
    - Error:
      > ERROR: Could not find a version that satisfies the requirement protobuf<4.0dev,>=3.12.0 (from grpcio-tools) (from versions: none)
      > ERROR: No matching distribution found for protobuf<4.0dev,>=3.12.0
     - Note: grpcio-tools version 1.48.0 has been 'yanked'. (https://pypi.org/project/grpcio-tools/1.48.0/#history)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185733
base-commit: 3cb9e43af5b31bdf7ca5548c6cf3ea6492141a3e
