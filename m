From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: init at 13_beta
Date: Wed, 16 Jun 2021 16:01:01 +0000
Message-ID: <120352.c862504213@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-862504213
X-GitHub-Login: dsommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I might be wrong, but I think that the python packages need to be wrapped with the correct PYTHONPATH, for the import to work. (e.g launching ./result/bin/openvpn3 didn't work on my side).

Hmm.  The `openvpn3` binary should not depend on Python at all; that's a C++ program.  The `openvpn2` "binary" is a Python script; PYTHONPATH might not be correct - but need to verify that better.  But can you clarify if you're using `openvpn3` or `openvpn2` first?

Also note that OpenVPN 2.x is using just `openvpn` (no digits), just so we don't mix in that into the confusion here.  The `openvpn2` Python script is a wrapper provided by OpenVPN 3 Linux, to give a more OpenVPN 2.x-like command line.
