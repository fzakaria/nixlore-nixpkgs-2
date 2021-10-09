From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon.switchboard-plug-parental-controls: init at 8.0.1
Date: Sat, 09 Oct 2021 03:41:36 +0000
Message-ID: <140430.c939217679@nixpkgs.nixlore.dev>
In-Reply-To: <140430@nixpkgs.nixlore.dev>
References: <140430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140430#issuecomment-939217679
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**TL;DR I haven't manage to get this working yet.**

Just tried this a little bit, but sorry I do not have time and interest to go deep into this yet, but I will post some of my findings.

By checking the build result I guess the package should be added to `services.dbus.packages` and `systemd.packages`. Then you should see `pantheon-parental-controls.service` starts.

After doing these, something like this will happen with probably requires `services.malcontent.enable` to be set.

```
AppsView.vala:232: Unable to get malcontent app filter: App filtering is globally disabled
```

Then this one, I found related file in `linux-pam` package but I am not sure how to deal with that.

```
Writer.vala:88: Failed to open file “/etc/security/time.conf”: No such file or directory
```

And FYI, I think this is hard coded in `src/common/Constants.vala.in`:

```vala
public const string PAM_TIME_CONF_PATH = "/etc/security/time.conf";
```

Then this one:

```
UserConfig.vala:76: Could not find daemon config file: /etc/pantheon-parental-controls/daemon.conf does not exist
```

Again from `src/common/Constants.vala.in` you can find:

```vala
public const string DAEMON_CONF_FILE = "@DAEMON_CONF_DIR@/daemon.conf";
```

Looking at the build result, I think some NixOS options can be created for this but I am not sure if the GUI interface will be still useful since then, or maybe we should put the file in other places?

```plain
# This is main configuration file for pantheon parental controls daemon.
# It is used to restrict users and control whethever they can or cannot
# access a specified service.
#
# a simple example of how a configuration for user "username" would look like:
#  [username]
#  Active=false
#  Targets=/path/to/executable1;/path/to/executable2;
#  BlockUrls=website1.com;website2.com
#  Admin=false
#
# End of example file.
```

Then by checking the source code, I also noticed that in `AccessControlLists.vala`, there is:

```vala
Process.spawn_async (null,
    { "setfacl", "-m", r, target },
    null,
    SpawnFlags.SEARCH_PATH | SpawnFlags.DO_NOT_REAP_CHILD,
    null,
    null);
```

`setfacl` is in `acl` package and I think we probably need to fix the path.

And finally, like other Pantheon components, the locale of this is not set up correctly and you can apply https://github.com/elementary/switchboard-plug-parental-controls/commit/843005b570fc5a661fe6e3f79e3730bc0b1138e8 if you wish, but not that important now I guess.
