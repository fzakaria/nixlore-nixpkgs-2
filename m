From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon.switchboard-plug-parental-controls: init at 8.0.1
Date: Sun, 10 Oct 2021 09:28:28 +0000
Message-ID: <140430.c939438786@nixpkgs.nixlore.dev>
In-Reply-To: <140430@nixpkgs.nixlore.dev>
References: <140430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140430#issuecomment-939438786
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just some progress notes:

I got the service, but it was not started.

```
[root@gaming:~]# systemctl status pantheon-parental-controls.service
○ pantheon-parental-controls.service - Pantheon Screen Time & Limits Daemon
     Loaded: loaded (/etc/systemd/system/pantheon-parental-controls.service; linked; vendor preset: enabled)
     Active: inactive (dead)
```

It is only started when the setting is enabled, which makes sense.

Then  i have seen some errors in the log, which i will figure out next.

```
[root@gaming:~]# journalctl -u pantheon-parental-controls.service
-- Journal begins at Tue 2021-08-03 01:49:06 CEST, ends at Sun 2021-10-10 07:09:02 CEST. --
Oct 10 07:08:42 gaming systemd[1]: Starting Pantheon Screen Time & Limits Daemon...
Oct 10 07:08:42 gaming pantheon-parent[7005]: UserConfig.vala:76: Could not find daemon config file: /etc/pantheon-parental-controls/daemon.conf does not exist
Oct 10 07:08:42 gaming pantheon-parent[7005]: UserConfig.vala:167: Failed to create file “etc/pantheon-parental-controls/daemon.conf.IUKEB1”: No such file or directory
Oct 10 07:08:42 gaming systemd[1]: Started Pantheon Screen Time & Limits Daemon.
Oct 10 07:08:42 gaming pantheon-parent[7005]: UserConfig.vala:136: Key file does not have key “BlockUrls” in group “davidak”
Oct 10 07:08:42 gaming pantheon-parent[7005]: UserConfig.vala:120: Key file does not have key “Targets” in group “davidak”
Oct 10 07:08:42 gaming pantheon-parent[7005]: UserConfig.vala:152: Key file does not have key “Admin” in group “davidak”
Oct 10 07:08:55 gaming pantheon-parent[7005]: UserConfig.vala:167: Failed to create file “etc/pantheon-parental-controls/daemon.conf.UTP6A1”: No such file or directory
Oct 10 07:08:55 gaming pantheon-parent[7005]: UserConfig.vala:136: Key file does not have key “BlockUrls” in group “davidak”
Oct 10 07:08:55 gaming pantheon-parent[7005]: Reader.vala:41: Failed to open file “/etc/security/time.conf”: No such file or directory
Oct 10 07:08:55 gaming pantheon-parent[7005]: UserConfig.vala:120: Key file does not have key “Targets” in group “davidak”
Oct 10 07:08:55 gaming pantheon-parent[7005]: UserConfig.vala:152: Key file does not have key “Admin” in group “davidak”
Oct 10 07:09:02 gaming pantheon-parent[7005]: UserConfig.vala:167: Failed to create file “etc/pantheon-parental-controls/daemon.conf.0170A1”: No such file or directory
Oct 10 07:09:02 gaming pantheon-parent[7005]: UserConfig.vala:152: Key file does not have key “Admin” in group “davidak”
Oct 10 07:09:02 gaming pantheon-parent[7005]: Writer.vala:88: Failed to open file “/etc/security/time.conf”: No such file or directory
```
