From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab backup restore doesn't work because of store path
Date: Tue, 16 May 2023 13:18:01 +0000
Message-ID: <231818.c1549661659@nixpkgs.nixlore.dev>
In-Reply-To: <231818@nixpkgs.nixlore.dev>
References: <231818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231818#issuecomment-1549661659
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

Did you run the gitlab-rake task as the gitlab user?

----

I tried to reproduce the behaviour on a test instance with the latest gitlab version (15.11.3) in `release-22.11` without success.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.1, NixOS, 22.11 (Raccoon), 22.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/etc/src/nixpkgs`
 - nixpkgs rev: `2eb0795720849ae19c068e39b17362d3ebcd585c`
 ```
 
My steps to reproduce were:  
(Please think before running any of the following commands!)  
- `systemctl start gitlab-backup.service`  
  Ensure a backup has been created
- `systemctl stop postgresql.service gitlab.target`
- `find /var/gitlab/state -mindepth 1 -maxdepth 1 -not -name backup -execdir rm -r {} +` (config.services.gitlab.statePath)
- `systemd-tmpfiles --create`
- `rm -rf /var/lib/postgresql/14` (config.services.postgresql.dataDir)
- `systemctl start gitlab-config.service gitaly.service gitlab-postgresql.service`  
  Ensure `/var/gitlab/state/tmp/sockets/gitaly.socket` has been created
- `sudo -u gitlab -H gitlab-rake gitlab:backup:restore RAILS_ENV=production force=yes`  
  (`force=yes` answers all interactive cli questions with `yes`)
- `systemctl start gitlab.target`
