From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Mon, 23 Oct 2023 00:00:08 +0000
Message-ID: <254813.c1774237521@nixpkgs.nixlore.dev>
In-Reply-To: <254813@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#issuecomment-1774237521
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried this on my host with both `pqpk`, and `pqsk` credentials present in `/nix` store (in one attempt), as well as in `/run/agenix` (in another attempt), and with both of them I get (after https://github.com/NixOS/nixpkgs/issues/258371#issuecomment-1742122403):

```
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state idle-server → pending-disconnect
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state pending-disconnect → processing-disconnect
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state processing-disconnect → disconnected
Oct 22 23:31:25 hostname (ss-start)[679811]: Successfully forked off '(sd-mkdcreds)' as PID 679814.
Oct 22 23:31:25 hostname (sd-mkdcre[679814]: Changing mount propagation /dev (MS_REC|MS_SLAVE "")
Oct 22 23:31:25 hostname (sd-mkdcre[679814]: Bind-mounting /run/credentials/rosenpass.service on /dev/shm (MS_BIND|MS_REC "")...
Oct 22 23:31:25 hostname systemd[1]: varlink: New incoming connection.
Oct 22 23:31:25 hostname systemd[1]: varlink: Connections of user 998: 0 (of 1024 max)
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Setting state idle-server
Oct 22 23:31:25 hostname systemd[1]: varlink-234: New incoming message: {"method":"io.systemd.UserDatabase.GetMemberships","parameters":{"groupName":"wheel","service":"io.systemd.DynamicUser"},"more":true}
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state idle-server → processing-method-more
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Sending message: {"error":"io.systemd.UserDatabase.NoRecordFound","parameters":{}}
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state processing-method-more → processed-method
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state processed-method → idle-server
Oct 22 23:31:25 hostname (sd-mkdcre[679814]: Changing mount flags /dev/shm (MS_NOSUID|MS_NODEV|MS_NOEXEC|MS_REMOUNT|MS_NOSYMFOLLOW|MS_BIND "")...
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Got POLLHUP from socket.
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state idle-server → pending-disconnect
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state pending-disconnect → processing-disconnect
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state processing-disconnect → disconnected
Oct 22 23:31:25 hostname systemd[1]: varlink: New incoming connection.
Oct 22 23:31:25 hostname systemd[1]: varlink: Connections of user 998: 0 (of 1024 max)
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Setting state idle-server
Oct 22 23:31:25 hostname systemd[1]: varlink-234: New incoming message: {"method":"io.systemd.UserDatabase.GetGroupRecord","parameters":{"gid":26,"service":"io.systemd.DynamicUser"}}
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state idle-server → processing-method
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Sending message: {"error":"io.systemd.UserDatabase.NoRecordFound","parameters":{}}
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state processing-method → processed-method
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state processed-method → idle-server
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Got POLLHUP from socket.
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state idle-server → pending-disconnect
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state pending-disconnect → processing-disconnect
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state processing-disconnect → disconnected
Oct 22 23:31:25 hostname systemd[1]: varlink: New incoming connection.
Oct 22 23:31:25 hostname (sd-mkdcre[679814]: Failed to write credential 'pqpk': No space left on device
Oct 22 23:31:25 hostname systemd[1]: varlink: Connections of user 998: 0 (of 1024 max)
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Setting state idle-server
Oct 22 23:31:25 hostname systemd[1]: varlink-234: New incoming message: {"method":"io.systemd.UserDatabase.GetMemberships","parameters":{"groupName":"video","service":"io.systemd.DynamicUser"},"more":true}
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state idle-server → processing-method-more
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Sending message: {"error":"io.systemd.UserDatabase.NoRecordFound","parameters":{}}
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state processing-method-more → processed-method
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state processed-method → idle-server
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Got POLLHUP from socket.
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state idle-server → pending-disconnect
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state pending-disconnect → processing-disconnect
Oct 22 23:31:25 hostname systemd[1]: varlink-234: Changing state processing-disconnect → disconnected
Oct 22 23:31:25 hostname (ss-start)[679811]: (sd-mkdcreds) failed with exit status 1.
Oct 22 23:31:25 hostname (ss-start)[679811]: rosenpass.service: Failed to set up credentials: Protocol error
Oct 22 23:31:25 hostname (ss-start)[679811]: rosenpass.service: Failed at step CREDENTIALS spawning /nix/store/xnd4vs34wjcn22a5wqsigjazwi53fjhi-unit-script-rosenpass-start/bin/rosenpass-start: Protocol error
Oct 22 23:31:25 hostname systemd[1]: Received SIGCHLD from PID 679811 ((ss-start)).
Oct 22 23:31:25 hostname systemd[1]: Child 679811 ((ss-start)) died (code=exited, status=243/CREDENTIALS)
Oct 22 23:31:25 hostname systemd[1]: rosenpass.service: Child 679811 belongs to rosenpass.service.
Oct 22 23:31:25 hostname systemd[1]: rosenpass.service: Main process exited, code=exited, status=243/CREDENTIALS
Oct 22 23:31:25 hostname systemd[1]: rosenpass.service: Failed with result 'exit-code'.
Oct 22 23:31:25 hostname systemd[1]: rosenpass.service: Service will not restart (restart setting)
Oct 22 23:31:25 hostname systemd[1]: rosenpass.service: Changed running -> failed
Oct 22 23:31:25 hostname systemd[1]: varlink-230: Sending message: {"parameters":{"cgroups":[{"mode":"auto","path":"/system.slice/rosenpass.service","property":"ManagedOOMSwap"},{"mode":"auto","path":"/system.slice/rosenpass.service","property":"ManagedOOMMemoryPressure"}]},"continues":true}
Oct 22 23:31:25 hostname systemd[1]: Sent message type=signal sender=n/a destination=n/a path=/org/freedesktop/systemd1 interface=org.freedesktop.DBus.Properties member=PropertiesChanged cookie=111895 reply_cookie=0 signature=sa{sv}as error-name=n/a error-message=n/a
Oct 22 23:31:25 hostname systemd[1]: rosenpass.service: Unit entered failed state.
Oct 22 23:31:25 hostname systemd[1]: rosenpass.service: Consumed 24ms CPU time, no IP traffic.
Oct 22 23:31:25 hostname systemd[1]: Spawning process to nuke '/tmp/systemd-private-28bc45272815484484d3f2524bf6b5dd-rosenpass.service-05mAT6'
Oct 22 23:31:25 hostname systemd[1]: Successfully forked off '(sd-rmrf)' as PID 679815.
Oct 22 23:31:25 hostname systemd[1]: Spawning process to nuke '/var/tmp/systemd-private-28bc45272815484484d3f2524bf6b5dd-rosenpass.service-dmD4vn'
Oct 22 23:31:25 hostname systemd[1]: Successfully forked off '(sd-rmrf)' as PID 679816.
```

I'm running the patch b24d3d4 applied on top of 7c9cc5a6e5d38010801741ac830a3f8fd667a7a0
