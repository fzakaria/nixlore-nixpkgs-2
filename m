From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/borgbackup: fix env vars not being passed verbatim in job wrappers
Date: Sat, 02 Jul 2022 11:53:57 +0000
Message-ID: <179899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179899
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg
Like in the borg-job systemd service, env var values are now passed verbatim to the borg process.
Previously, the var values were evaluated as bash double quoted strings in the Nix build environment for the job wrapper .

Test this with:
```bash
read -d '' container <<'EOF' || :
{
  containers.borg-test = {
    config = {
      documentation.enable = false;
      services.borgbackup.jobs.main = {
        startAt = [];
        paths = [ "/" ];
        repo = "myrepo";
        encryption.mode = "none";
        environment.BORG_REMOTE_PATH = "$HOME/bin/borg";
      };
    };
  };
}
EOF
extra-container shell --nixpkgs-path /home/main/d/nix-dev/nixpkgs -E "$container" --run c bash -c 'cat $(which borg-job-main)' | grep BORG_REMOTE_PATH
```
Output before this PR:
```
export BORG_REMOTE_PATH='/homeless-shelter/bin/borg'
```
Output after this PR:
```
export BORG_REMOTE_PATH='$HOME/bin/borg'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179899
base-commit: b2aeb9072b698553c2332e6bd6128eb0dce5e9ee
