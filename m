From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PAM authentication for nginx not working on NixOS
Date: Thu, 25 Mar 2021 10:47:33 +0000
Message-ID: <117578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117578
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Using PAM authentication with nginx doesn't work. The credentials aren't accepted and just asked again (and again).

**To Reproduce**

Add the following to you `configuration.nix` (based on https://nixos.wiki/wiki/Nginx):

```
  security.pam.services.nginx.setEnvironment = false;
  systemd.services.nginx.serviceConfig.SupplementaryGroups = [ "shadow" ];
  users.extraUsers.nginx.extraGroups = [ "shadow" ];  # this shouldn't be needed, but just in case..
  services.nginx = {
    enable = true;
    package = (pkgs.nginx.override { modules = [ pkgs.nginxModules.pam ]; });
    virtualHosts.foo = {
      root = "/var/lib/www";
      extraConfig = ''
        auth_pam  "Foo Bar";
        auth_pam_service_name "nginx";
      '';
    };
  };
```

Create `/var/lib/www/index.html` with some content:

```
Hello World!
```

Make sure the file is readable by nginx:

```
$ ls -la /var/lib/www
total 12
drwxr-xr-x  2 jluttine users 4096 Mar 25 12:40 .
drwxr-xr-x 42 root     root  4096 Mar 25 11:32 ..
-rw-r--r--  1 jluttine users   13 Mar 25 11:32 index.html
```
Also, make sure that `/etc/shadow` is readable by group `shadow` (this was fixed very recently in nixpkgs):

```
$ ls -l /etc/shadow
-rw-r----- 1 root shadow 1029 Mar 25 12:27 /etc/shadow
```

Run, for instance, `sudo nixos-rebuild test`, and browse to `127.0.0.1`. The web page asks for authentication. Enter your username and password.

The authentication fails and credentials are asked again (and again and again ...).

From `journalctl -u nginx`:

```
Mar 25 14:17:48 leevi systemd-coredump[20025]: [🡕] Process 20023 (unix_chkpwd) of user 60 dumped core.
Mar 25 14:17:48 leevi [19990]: pam_unix(nginx:auth): unix_chkpwd abnormal exit: 134
Mar 25 14:17:48 leevi [19990]: pam_unix(nginx:auth): authentication failure; logname= uid=60 euid=60 tty= ruser= rhost=127.0.0.1  user=jluttine
Mar 25 14:17:51 leevi nginx[19990]: 2021/03/25 14:17:48 [error] 19990#19990: *1 PAM: user 'jluttine' - not authenticated: Authentication failure, client: 127.0.0.1, server: foo, request: "GET / HTTP/1.1", host: "127.0.0.1"
```

**Expected behavior**

The authentication should pass and you should see "Hello World!" page.



**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.106, NixOS, 21.05.git.f5e8bdd07d1 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/etc/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.nginx
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117578
