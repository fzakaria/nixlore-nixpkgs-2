From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syncthing service doesn't delete folders when `overrideFolders = true`, and folder IDs contain a `/`.
Date: Sun, 08 Oct 2023 10:42:05 +0000
Message-ID: <259748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259748
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As described in #259256, apparently the `curl -X DELETE` command fails for folders that contain "/". we are not really sure whether that is related to bash quoting, or is it an upstream issue. Upstream does accepts IDs with `/` in them, and accepts them in a `curl -X PUT` that includes a full config with a `/` in a directory ID.

### Steps To Reproduce

This is theoretical - I haven't done it myself. I think this is reproducible without even changing the NixOS configuration.

1. Via the web interface, create a folder with an ID such as `test/id`.
2. Try to `curl -X DELETE` it via the API (haven't constructed a command yet).
3. Observe that the folder is not deleted.

### Expected behavior

The folder is deleted.

### Additional context

@Lassulus observed this issue in #259256.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259748
