From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] test-driver.py: handle qemu process exit
Date: Sat, 10 Jul 2021 09:11:35 +0000
Message-ID: <129829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129829
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qemu` process may exit during execution of the test.

It could happen 
 * due to a bug (we are testing software for bugs, so they are expected)
 * or after the guest executes `poweroff`
 * or user click [x] if the test is run intercatively

Now, testdriver just hangs forever in such cases

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129829
base-commit: faec8bbbf78f3a1e3439c321c2270b2f9209bff1
