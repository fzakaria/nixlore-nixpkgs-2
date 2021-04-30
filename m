From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix.gc.automatic`: default to true
Date: Fri, 30 Apr 2021 14:41:09 +0000
Message-ID: <120759.c830142014@nixpkgs.nixlore.dev>
In-Reply-To: <120759@nixpkgs.nixlore.dev>
References: <120759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120759#issuecomment-830142014
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe instead run something like this in a systemd timer?
```sh
#!/bin/sh

avail=$(df --block-size=1G /nix | tail -1 | awk '{print $4}') # GB
if [ "$avail" -lt "1" ]; then
    notid=$(gdbus call --session     --dest=org.freedesktop.Notifications     --object-path=/org/freedesktop/Notifications     --method=org.freedesktop.Notifications.Notify     "NixOS" 0 "nix-snowflake" 'Low on disk space' 'You seem to be low on disk space. NixOS keeps old unused versions of software locally so you may want to delete them. This is called garbage collection. You may also want to delete old versions of you whole system although this prevents you from rolling back.'     '["help","Help","run-gc","Only GC","run-gc-d","Also delete old generations"]' '{"urgency": <0>}' 0 | sed -r 's/\(uint32 ([0-9]*),\)/\1/')
    echo $notid
    gdbus monitor --session --dest=org.freedesktop.Notifications --object-path=/org/freedesktop/Notifications |
    while IFS= read -r line
    do
        echo $line
        if echo $line | egrep --color "/org/freedesktop/Notifications: org.freedesktop.Notifications.NotificationClosed \(uint32 $notid, uint32 [0-9]+\)"; then
            pkill -SIGINT -P $$
            exit 0
        fi
        if echo $line | grep --color "/org/freedesktop/Notifications: org.freedesktop.Notifications.ActionInvoked (uint32 $notid, 'help')"; then
            xdg-open "https://nixos.org/guides/nix-pills/garbage-collector.html"
        fi
        if echo $line | grep --color "/org/freedesktop/Notifications: org.freedesktop.Notifications.ActionInvoked (uint32 $notid, 'run-gc')"; then
            nix-collect-garbage
        fi
        if echo $line | grep --color "/org/freedesktop/Notifications: org.freedesktop.Notifications.ActionInvoked (uint32 $notid, 'run-gc-d')"; then
            nix-collect-garbage -d
        fi
    done
fi
```
