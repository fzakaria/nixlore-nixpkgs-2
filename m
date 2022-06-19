From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nomad module does not support systemd LoadCredential + CREDENTIALS_DIRECTORY
Date: Sun, 19 Jun 2022 19:03:42 +0000
Message-ID: <178269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178269
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I currently generate an HCL file with my consul token and nomad server encryption key.  When dropping privileges, it requires me keeping this HCL file world readable.

Having support for `LoadCredentials` (easy to override as-is) and `$CREDENTIALS_DIRECTORY` (not overridable due to `path` type requirement on `services.nomad.extraSettingsPath`) would allow systemd to copy secrets somewhere readable by nomad.

### Steps To Reproduce
1. Set services.nomad.extraSettingsPaths to contain a root:root 0400 file.
2. Set services.nomad.dropPrivileges = true
3. Set services.nomad.enable = true
4. (potentially more settings for a minimum viable nomad config)

### Expected behavior
Nomad reads secrets from extra settings HCL file, starts successfully.

### Additional context
Add any other context about the problem here.

### Notify maintainers
No official maintainers, but @GTrunSec @nh2 may have ideas.

I spent some time experimenting, root of the problem is that we need to pass "-config ${CREDENTIALS_DIRECTORY}/somefile.hcl" in ExecStart, along with those files in the LoadCredentials systemd stanza.  I'm not sure if there is an idiomatic way to do this in Nix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178269
