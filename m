From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unityhub: unity account signup fails when firewall is enabled
Date: Sat, 25 Mar 2023 20:07:02 +0000
Message-ID: <223127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223127
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After updating unityhub to v3.4.1, it seems the signup process fails whenever the NixOS firewall is enabled, and it has to be manually disabled temporarily to allow the signup process to complete. A possible fix for this would be to figure out which ports the application requires to be open and creating a module that opens those ports for the user.

### Steps To Reproduce
_Modified version of original post by @hyphenrf in https://github.com/NixOS/nixpkgs/issues/204005#issuecomment-1424308394_
1. open the hub
2. click sign in, it opens the default browser window (likely with xdg-open)
3. sign in on the browser, it redirects to a `unityhub://login?...` URL
4. if x-scheme-handler is set up correctly, and the browser allows redirection, the hub picks up the URL
5. once the token is picked up from the URL, finalize the sign-in process in the hub
    - this last step fails when the NixOS firewall is enabled

### Expected behavior
The signup process should work without having to manually disable the entire firewall.

### Additional context
This issue was created as a recommended follow up to problems noticed in #204005 by @Philipp-M and @hyphenrf.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.6, NixOS, 23.05 (Stoat), 23.05.20230325.8f40f2f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(huantian): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223127
