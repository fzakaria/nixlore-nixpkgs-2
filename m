From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trash-cli || TypeError: '<' not supported between instances of 'NoneType' and 'datetime.datetime'
Date: Thu, 26 Jan 2023 18:29:45 +0000
Message-ID: <212817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212817
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `trash-restore` yields
```
~ ❯ trash-restore
Traceback (most recent call last):
  File "/nix/store/r2y30jfi20krkf2dplf5cj1mvx7j2qbw-trash-cli-0.22.10.20/bin/.trash-restore-wrapped", line 6, in <module>
    sys.exit(main())
  File "/nix/store/r2y30jfi20krkf2dplf5cj1mvx7j2qbw-trash-cli-0.22.10.20/lib/python3.10/site-packages/trashcli/restore.py", line 117, in main
    ).run(sys.argv)
  File "/nix/store/r2y30jfi20krkf2dplf5cj1mvx7j2qbw-trash-cli-0.22.10.20/lib/python3.10/site-packages/trashcli/restore.py", line 307, in run
    trashed_files = sorted(trashed_files,
TypeError: '<' not supported between instances of 'NoneType' and 'datetime.datetime'
```
It used to work before, i don't know why it doesn't anymore.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `trash-cli`
2. run `trash-restore`

### Expected behavior
Showing a list of the files in trash with index numbers for selecting them to be restored.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@rycee

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212817
