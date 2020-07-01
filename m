From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad-vpn 2020.5 broken
Date: Wed, 01 Jul 2020 09:59:24 +0000
Message-ID: <91923.c652321692@nixpkgs.nixlore.dev>
In-Reply-To: <91923@nixpkgs.nixlore.dev>
References: <91923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91923#issuecomment-652321692
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got some more logging than provided in the systemd logs running it manually:
```log
...
[2020-07-01 10:47:50.852][mullvad_daemon::relays][DEBUG] Relay list updater thread has finished
[2020-07-01 10:47:50.852][mullvad_daemon][INFO] Management interface shut down
[2020-07-01 10:47:51.852][mullvad_daemon][ERROR] Error: Unable to initialize daemon
Caused by: Tunnel state machine error
Caused by: Failed to initialize the route manager
Caused by: Internal route manager error
Caused by: Unable to create routing table for split tunneling
Caused by: No such file or directory (os error 2)
[2020-07-01 10:47:51.852][mullvad_daemon][DEBUG] Process exiting with code 1
```
The code in question seems to be here:

```rust
let file = fs::OpenOptions::new()
    .read(true)
    .open(RT_TABLES_PATH)
    .map_err(Error::ExclusionsRoutingTableSetup)?;
```
[link](https://github.com/mullvad/mullvadvpn-app/blob/9198c0971896713a8c5a05b592f1913b686025c4/talpid-core/src/routing/linux.rs#L163-L166)

the path it's trying to write to is:

```rust
const RT_TABLES_PATH: &str = "/etc/iproute2/rt_tables";
```
[link](https://github.com/mullvad/mullvadvpn-app/blob/9198c0971896713a8c5a05b592f1913b686025c4/talpid-core/src/routing/linux.rs#L39)

The whole function `initialize_exclusions_table` is new in `2020.5`.

`/etc/iproute2` doesn't exist on my machine
