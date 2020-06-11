From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildPythonPackage: do not add `checkInputs` to PYTHONPATH until checkPhase
Date: Thu, 11 Jun 2020 09:00:32 +0000
Message-ID: <90131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90131
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`checkInputs` get added to `PYTHONPATH`, hiding the fact a runtime dependency may be missing

**Expected behavior**
Dependencies added in `checkInputs` should not be seen during `installPhase`.

Python's setup hook does not consider phases. `checkInputs` should not be added to `buildInputs` until the `checkPhase` is reached. That would require a different approach in the `stdenv`, essentially, inputs per phase as a new dimension. What do you think here @Ericson2314 ?

Alternatively, we should consider running tests in a separate derivation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90131
