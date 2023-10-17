From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.vunit: init at 4.7.0
Date: Tue, 17 Oct 2023 16:51:07 +0000
Message-ID: <233474.r1682871051@nixpkgs.nixlore.dev>
In-Reply-To: <233474@nixpkgs.nixlore.dev>
References: <233474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233474#pullrequestreview-1682871051
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good work!

This folder strikes me as not needed: `lib/python3.10/site-packages/vunit/vhdl/JSON-for-VHDL/tests`

The reason its included is likely [here](https://github.com/VUnit/vunit/blob/7d7ae16d1af8d85ad28a0d5d91e62958452399a2/setup.py#L47-L50), and its [intent](https://github.com/VUnit/vunit/pull/582) seem to be to not distribute them? If you opt not to remove the `tests` folder:

* This file seems to require docker: `lib/python3.10/site-packages/vunit/vhdl/JSON-for-VHDL/tests/run.sh`
* This file seems to require GHDL: `lib/python3.11/site-packages/vunit/vhdl/JSON-for-VHDL/tests/ghdl/Boards2.sh`

---

Result of `nixpkgs-review pr 233474` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python310Packages.vunit
- python310Packages.vunit.dist
- python311Packages.vunit
- python311Packages.vunit.dist
