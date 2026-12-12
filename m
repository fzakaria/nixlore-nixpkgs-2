From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teams: 25255.703.3981.5698 -> 26304.1206.5384.1209
Date: Sat, 12 Dec 2026 19:44:29 +0000
Message-ID: <601497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601497
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212194429.hZ0F8gfMrBZbF4z5OShBNF-kwAgnOuS4IGbzpGqf9ok@z>

## Summary

```diff
- version = "25255.703.3981.5698";
+ version = "26304.1206.5384.1209";
+ dontFixup = true;
+ mainDarwinApp = "Microsoft Teams.app";
```

```text
Applications/Microsoft Teams.app
bin/teams -> Applications/Microsoft Teams.app/Contents/MacOS/MSTeams
```

[Version update history for Teams app deployments](https://learn.microsoft.com/en-us/officeupdates/teams-app-versioning)

## Evidence

```console
$ bash pkgs/by-name/te/teams/update.sh
Update 25255.703.3981.5698 -> 26304.1206.5384.1209
```

```text
sha256-UjwXOULxN134wo/pchcRMTy1ZFYlehgCU6gL8ndIvoM=
```

```console
$ codesign --verify --deep --strict "$app"
$ codesign -dv --verbose=4 "$app"
Identifier=com.microsoft.teams2
Authority=Developer ID Application: Microsoft Corporation (UBF8T346G9)
TeamIdentifier=UBF8T346G9
$ spctl --assess --type execute --verbose=2 "$app"
source=Notarized Developer ID
```

## Things done

- [x] Fits [CONTRIBUTING.md] and [pkgs/README.md].
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR.

Assisted-by: OpenAI Codex (GPT-6.2-sol)

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601497
base-commit: 7b78400c6db81c8e44cfb34c37d61bca9797406d
