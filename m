From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Tue, 29 Aug 2023 00:17:17 +0000
Message-ID: <247766.c1696593294@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1696593294
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The next failure:

```
(finished: waiting for unit default.target with user alice, in 3.98 seconds)
machine: must succeed: getfacl -p /dev/snd/timer
(finished: must succeed: getfacl -p /dev/snd/timer, in 0.55 seconds)
(finished: subtest: Login to GNOME with GDM, in 189.27 seconds)
subtest: Wait for GNOME Shell
machine: waiting for success: su - alice -c 'DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus gdbus call --session -d org.gnome.Shell -o /org/gnome/Shell -m org.gnome.Shell.Eval Main.layoutManager._startingUp' | grep -q 'true,..false'
machine # [  175.337781] su[1332]: Successful su for alice by root
machine # [  175.575739] su[1332]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # Error: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: Object does not exist at path “/org/gnome/Shell”
machine # [  176.561221] su[1332]: pam_unix(su:session): session closed for user alice
machine # [  178.112394] su[1342]: Successful su for alice by root
machine # [  178.176611] su[1342]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # Error: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: Object does not exist at path “/org/gnome/Shell”
machine # [  178.495805] su[1342]: pam_unix(su:session): session closed for user alice
```

Edit: Succeed after some retries, not investigating for now
