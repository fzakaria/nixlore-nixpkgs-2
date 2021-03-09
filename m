From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evolution-data-server: enable phone number support
Date: Tue, 09 Mar 2021 21:52:33 +0000
Message-ID: <115123.c794505888@nixpkgs.nixlore.dev>
In-Reply-To: <115123@nixpkgs.nixlore.dev>
References: <115123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115123#issuecomment-794505888
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thanks for running the review!
I wasn't able to access the error log you posted for folks, so I tried to build folks and posted the log here: https://termbin.com/srph

The problem is with the checkPhase and I *think* this is the relevant part of the error:
```
dbus-daemon[3312]: [session uid=1000 pid=3312] Unable to reload configuration: Failed to open "/build/g-test-dbus-WAOXZ0": No such file or directory
dbus-daemon[3312]: Unable to reload configuration: Failed to open "/build/g-test-dbus-WAOXZ0": No such file or directory
dbus-daemon[3312]: [session uid=1000 pid=3312] Unable to reload configuration: Failed to open "/build/g-test-dbus-WAOXZ0": No such file or directory
dbus-daemon[3312]: Unable to reload configuration: Failed to open "/build/g-test-dbus-WAOXZ0": No such file or directory
dbus-daemon[3312]: [session uid=1000 pid=3312] Unable to reload configuration: Failed to open "/build/g-test-dbus-WAOXZ0": No such file or directory
dbus-daemon[3312]: Unable to reload configuration: Failed to open "/build/g-test-dbus-WAOXZ0": No such file or directory
```
I'm not entirely sure why this change resulted in a dbus error, but I'll try and work through it further when I can.
