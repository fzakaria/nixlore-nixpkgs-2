From: "vi-technocat" <vi-technocat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Curtail: Processing jpg files to a new file writes log line to head of file
Date: Sat, 24 Dec 2022 19:14:47 +0000
Message-ID: <207608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207608
X-GitHub-Login: vi-technocat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When processing jpg files with curtail, a single line of log is written to the head of the output file, resulting in a 'corrupted' file. This only occurs on the NixOS version, the same version flatpak functions as expected.

### Steps To Reproduce
1. Launch curtail
2. Configure it to 'save the compressed image into a new file'.
3. Drag and drop a jpg / jpeg file onto it to process.
4. View the result with `head -2 <file>`

The result will look like this:
`❯ head -2 576-1024-min.jpg`
`/mnt/v-tb/test/576-1024.jpg 576x1024 24bit N JFIF  [OK] 84178 --> 84178 bytes (0.00%), optimized.`
`����JFIF��C`

### Expected behavior
The output jpg file will not contain a line telling how well it was optimised.

### Screenshots
Not sure why but GitHub is failing on uploading files for me, but that `head -2` command shows the issue.

### Additional context
This only happens on the NixOS version, the same settings don't produce the same issues on the flatpak of the same version.

### Notify maintainers
@schuelermine

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0, NixOS, 22.11 (Raccoon), 22.11.20221217.0938d73`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207608
