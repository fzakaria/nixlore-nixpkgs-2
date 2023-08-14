From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS VM Test OCR seems slow
Date: Mon, 14 Aug 2023 12:53:07 +0000
Message-ID: <249113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249113
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

OCR appears to take on the order of ten seconds to run for a single screenshot.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `cd` to a fresh directory
2. `rm key key.pub; nix run nix/2.17.0#hydraJobs.tests.nix-copy.driverInteractive`
3. `test_script()`
4. make both the "client" window and the terminal visible; watch them

### Expected behavior

OCR is faster and/or we run it in a resource friendly way.

Possible improvements
- Refine the measurements so we can easily make out which part is slow
   - waiting for the screenshot to download
   - waiting for the ocr
   - waiting for the machine to boot (nice to have; can be inferred manually from the other two)
- Add exponential backoff such that slow tests and tests that time out don't occupy a core for 90% of the time. Ideally the initial backoff period matches the OCR time.
- Pick a faster OCR implementation
- Preprocess the screenshot to remove all-black areas
- Wait a small fraction of a second before taking the screenshot. I believe a tiny delay would be worth it if it means that a 10 second delay can be avoided in a decent number of cases.

### Screenshots

### Additional context

- Noticed in https://github.com/NixOS/nix/pull/8569

### Notify maintainers

@tfc

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249113
