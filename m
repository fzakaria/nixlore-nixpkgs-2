From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox always managed by organization
Date: Thu, 08 Apr 2021 22:43:39 +0000
Message-ID: <118860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118860
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since eedee46f `pkgs.firefox` is always "managed by your organization". This is because the `Extensions` section of `enterprisePolicies` is always set, probably due to broken bracketing here:

https://github.com/NixOS/nixpkgs/blob/6da2f72f69ff212ca7ee842744e122bacdc18788/pkgs/applications/networking/browsers/firefox/wrapper.nix#L99-L127

resulting in `policies.json` always containing at least:

```json
{"policies":{"Extensions":{"Install":[]}}}
```

*I'm not sure, but I think this broke the auto update of my addons, which are not managed by NixOS.*

**Expected behavior**
Have managed firefox be completely opt-in.

**Author**
@Luis-Hebendanz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118860
