From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.podman: Test that a volume is writable
Date: Mon, 01 Nov 2021 18:36:54 +0000
Message-ID: <143989.c956487559@nixpkgs.nixlore.dev>
In-Reply-To: <143989@nixpkgs.nixlore.dev>
References: <143989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143989#issuecomment-956487559
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/podman the last test case hangs, whereas the equivalent non-docker-socket test case passes.

relevant log
```
Podman volumes are writable and persistent, when created via docker socket
podman: must succeed: docker run --rm --name vol-write -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -v test-volume-2:/data scratchimg /bin/sh -c 'echo volume-works >/data/file'; echo DOCKER: $? >/dev/console
podman # [   90.287088] podman[3136]: @ - - [01/Nov/2021:18:25:49 +0000] "HEAD /_ping HTTP/1.1" 200 0 "" "Docker-Client/20.10.9 (linux)"
podman # [   90.382137] podman[3136]: 2021-11-01 18:25:49.134336364 +0000 UTC m=+4.869397368 volume create test-volume-2
podman # [   90.383769] podman[3136]:
podman # [   90.392626] podman[3136]: 2021-11-01 18:25:49.144684048 +0000 UTC m=+4.879746449 container create 7da9d037e21ba257ebef11ad5a83e03f1bb314db7c93b6c5ee9ca794d280a810 (image=localhost/scratchimg:latest, name=vol-write)
podman # [   90.400289] podman[3136]: @ - - [01/Nov/2021:18:25:49 +0000] "POST /v1.40/containers/create?name=vol-write HTTP/1.1" 201 88 "" "Docker-Client/20.10.9 (linux)"
podman # [   90.414969] podman[3136]: time="2021-11-01T18:25:49Z" level=info msg="Got pod network &{Name:vol-write Namespace:vol-write ID:7da9d037e21ba257ebef11ad5a83e03f1bb314db7c93b6c5ee9ca794d280a810 NetNS:/run/netns/cni-b060c722-8f11-e3d0-4455-1aa4e24b9f40 Networks:[{Name:podman Ifname:eth0}] RuntimeConfig:map[podman:{IP: MAC: PortMappings:[] Bandwidth:<nil> IpRanges:[]}] Aliases:map[]}"
podman # [   90.420777] podman[3136]: time="2021-11-01T18:25:49Z" level=info msg="Adding pod vol-write_vol-write to CNI network \"podman\" (type=bridge)"
podman # [   90.542889] IPv6: ADDRCONF(NETDEV_CHANGE): eth0: link becomes ready
podman # [   90.543948] cni-podman0: port 1(veth59a4a177) entered blocking state
podman # [   90.544727] cni-podman0: port 1(veth59a4a177) entered disabled state
podman # [   90.546582] device veth59a4a177 entered promiscuous mode
podman # [   90.548630] cni-podman0: port 1(veth59a4a177) entered blocking state
podman # [   90.549725] cni-podman0: port 1(veth59a4a177) entered forwarding state
podman # [   90.547773] dhcpcd[879]: veth59a4a177: IAID 24:d0:58:e7
podman # [   90.548703] dhcpcd[879]: veth59a4a177: adding address fe80::ae:24ff:fed0:58e7
podman # [   90.748437] systemd[1]: Started libcrun container.
podman # [   90.770530] podman[3136]: time="2021-11-01T18:25:49Z" level=info msg="Got Conmon PID as 3806"
podman # [   90.780420] podman[3136]: 2021-11-01 18:25:49.530972249 +0000 UTC m=+5.266032694 container init 7da9d037e21ba257ebef11ad5a83e03f1bb314db7c93b6c5ee9ca794d280a810 (image=localhost/scratchimg:latest, name=vol-write)
podman # [   90.786328] podman[3136]: time="2021-11-01T18:25:49Z" level=info msg="Performing HTTP Hijack attach to container 7da9d037e21ba257ebef11ad5a83e03f1bb314db7c93b6c5ee9ca794d280a810"
podman # [   90.789456] podman[3136]: 2021-11-01 18:25:49.531401074 +0000 UTC m=+5.266461241 container attach 7da9d037e21ba257ebef11ad5a83e03f1bb314db7c93b6c5ee9ca794d280a810 (image=localhost/scratchimg:latest, name=vol-write)
podman # [   90.791465] dhcpcd[879]: veth59a4a177: soliciting a DHCP lease
podman # [   90.835299] systemd[1]: libpod-7da9d037e21ba257ebef11ad5a83e03f1bb314db7c93b6c5ee9ca794d280a810.scope: Deactivated successfully.
podman # [   90.841160] podman[3136]: 2021-11-01 18:25:49.588966491 +0000 UTC m=+5.324026378 container start 7da9d037e21ba257ebef11ad5a83e03f1bb314db7c93b6c5ee9ca794d280a810 (image=localhost/scratchimg:latest, name=vol-write)
podman # [   90.849575] podman[3136]: @ - - [01/Nov/2021:18:25:49 +0000] "POST /v1.40/containers/7da9d037e21ba257ebef11ad5a83e03f1bb314db7c93b6c5ee9ca794d280a810/start HTTP/1.1" 204 0 "" "Docker-Client/20.10.9 (linux)"
podman # [   90.858496] podman[3136]: @ - - [01/Nov/2021:18:25:49 +0000] "POST /v1.40/containers/7da9d037e21ba257ebef11ad5a83e03f1bb314db7c93b6c5ee9ca794d280a810/attach?stderr=1&stdout=1&stream=1 HTTP/1.1" 101 0 "" "Docker-Client/20.10.9 (linux)"
podman # [   90.874177] podman[3136]: 2021-11-01 18:25:49.599008829 +0000 UTC m=+5.334068995 container died 7da9d037e21ba257ebef11ad5a83e03f1bb314db7c93b6c5ee9ca794d280a810 (image=localhost/scratchimg:latest, name=vol-write)
podman # [   90.881791] systemd[1]: var-lib-containers-storage-overlay-dbf25faf80ec60a869dcd547d88a1814f8f0d98c7fd8578a93c8839ca321cf40-merged.mount: Deactivated successfully.
podman # [   91.016519] dhcpcd[879]: veth59a4a177: soliciting an IPv6 router
podman # [  103.711755] dhcpcd[879]: veth59a4a177: no IPv6 Routers available
```
As you can see in the log I also added a command that would write to the log, but it did not run. This means we can rule out a bug in the test framework. What else could be wrong?
