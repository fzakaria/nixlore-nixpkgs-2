From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snakemake: 5.17.0 -> 5.19.3
Date: Fri, 03 Jul 2020 03:39:31 +0000
Message-ID: <92127.c653324885@nixpkgs.nixlore.dev>
In-Reply-To: <92127@nixpkgs.nixlore.dev>
References: <92127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92127#issuecomment-653324885
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[5.19.3] - 2020-06-16
=====================
Changed
-------
- Performance improvements for DAG generation (up to 7x in the google cloud, anything from a little to massive in a cluster, depending on the overall filesystem performance).
- Made harcoded bucket in google cloud executor configurable.
- Improved speed of --unlock command.


[5.19.2] - 2020-06-04
=====================
Changed
-------
- Fixed a bug in script and wrapper directives. Tried to decode a str.

[5.19.1] - 2020-06-03
=====================
Changed
-------
- Fixed an issue with the parameter linting code, that could cause an index out of bounds exception.

[5.19.0] - 2020-06-02
=====================
Added
-----
- The multiext function now allows arbitrary file extensions (no longer required to start with a "." (thanks to @jafors)
- The include directive can now also take a Pathlib Path object (thanks to @mbhall88).

Changed
-------
- Jupyter notebook integration no longer automatically starts a browser.
- Empty directories are cleaned up after workflow execution.
- Fixed directory handling: no longer fail if the same job writes both a dir and a contained file.
- Linter now recommends using spaces only for indentation.
- Persistence dir "aux" has been renamed to "auxilliary" in order to make windows happy.
- Linter now distinguishes awk syntax from regular variable usage.
- Various bug fixes for Windows (thanks to @melund).
 

[5.18.0] - 2020-05-21
=====================
Added
-----
- Native Google Cloud support via the (despite the name generic) lifesciences API.
- Ability to optionally exchange the conda frontend to mamba (faster and sometimes more correct) instead of conda.

Changed
-------
- Improved notebook integration experience, with various removed bugs and pitfalls.
- Auto-retry google storage API calls on transient or checksum errors.
