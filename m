From: "dfrazao" <dfrazao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.docker.rootless.daemon.settings is not working
Date: Mon, 25 Nov 2024 12:12:32 +0000
Message-ID: <258141.c2497850156@nixpkgs.nixlore.dev>
In-Reply-To: <258141@nixpkgs.nixlore.dev>
References: <258141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258141#issuecomment-2497850156
X-GitHub-Login: dfrazao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested with the appendix `--user` to the commands you've listed, and these are the outputs:

for `systemctl --user`:

```
  docker-01b27f38970b685be254e2440e8830bf9076972353b69409e268b55cc22b5b4c.scope            loaded active running libcontainer container 01b27f38970b685be254e2440e8830bf9076972353b69409e268b55cc22b5b4c
  docker-0490b576e9c407d6ce200508d333635340a535cf4a3c2823dcbb1d7f6da83d51.scope            loaded active running libcontainer container 0490b576e9c407d6ce200508d333635340a535cf4a3c2823dcbb1d7f6da83d51
  docker-179a18cb8d88a5ddc9004d34b0e90e19b21588f80f65190ac427d7c28d01a4b2.scope            loaded active running libcontainer container 179a18cb8d88a5ddc9004d34b0e90e19b21588f80f65190ac427d7c28d01a4b2
  docker-2d2adfefc962b28893d80b1cb7ee6ed1d4a38e5476ae743dd527bfc73a0d729c.scope            loaded active running libcontainer container 2d2adfefc962b28893d80b1cb7ee6ed1d4a38e5476ae743dd527bfc73a0d729c
  docker-34121cb7daa3bc8603f625728b1b2f0dbc56ac13a566c5df2b11f62041089c2b.scope            loaded active running libcontainer container 34121cb7daa3bc8603f625728b1b2f0dbc56ac13a566c5df2b11f62041089c2b
  docker-64cc9d2187b09d7ebe4a20c9c9d6c93b4950b4c7a5736c7fc81408b8e201b556.scope            loaded active running libcontainer container 64cc9d2187b09d7ebe4a20c9c9d6c93b4950b4c7a5736c7fc81408b8e201b556
  docker-6c12d8bf71c775d3ea8bafd99438535e9c8af3299c0b56c3496f4778132b3c9a.scope            loaded active running libcontainer container 6c12d8bf71c775d3ea8bafd99438535e9c8af3299c0b56c3496f4778132b3c9a
  docker-6e978b18f6556037188f08c46e3fd7e12a571b08ecf6f6feb12fce9453fa187e.scope            loaded active running libcontainer container 6e978b18f6556037188f08c46e3fd7e12a571b08ecf6f6feb12fce9453fa187e
  docker-72b6e8957f1e1ce9b31e242354791ad66e05192895e205462d39ff312fae61ac.scope            loaded active running libcontainer container 72b6e8957f1e1ce9b31e242354791ad66e05192895e205462d39ff312fae61ac
  docker-79a4073a5ad19b1a68b1c9a09fd3a2e12e879183a4364acb62d3eaeb0c7f35d6.scope            loaded active running libcontainer container 79a4073a5ad19b1a68b1c9a09fd3a2e12e879183a4364acb62d3eaeb0c7f35d6
  docker-86c489c7fc586ed0b531d1daba9a8b54e175753318d5c91057a6021858e60da1.scope            loaded active running libcontainer container 86c489c7fc586ed0b531d1daba9a8b54e175753318d5c91057a6021858e60da1
  docker-9b062961ee0564617f46944508cb58165878ec37df09e9c19526920636e2a62c.scope            loaded active running libcontainer container 9b062961ee0564617f46944508cb58165878ec37df09e9c19526920636e2a62c
  docker-9f7d25c9ce6f6e0366e5622d909e869fedc542429fcff4eaf134762b9ca2834c.scope            loaded active running libcontainer container 9f7d25c9ce6f6e0366e5622d909e869fedc542429fcff4eaf134762b9ca2834c
  docker-b17543e115a6c31897dfc2e4c58c7e234f3bb336d3a8a01be829fc3e0dc451e3.scope            loaded active running libcontainer container b17543e115a6c31897dfc2e4c58c7e234f3bb336d3a8a01be829fc3e0dc451e3
  docker-e999330da2e50c4d03c70fa26e8d457976f928f60e71ebae6cb7fe8f31d279fa.scope            loaded active running libcontainer container e999330da2e50c4d03c70fa26e8d457976f928f60e71ebae6cb7fe8f31d279fa
  docker-f8a6f16f962e3af93a593bb9b39cf3eb4ebd33357ce1480c0a525347d15d041e.scope            loaded active running libcontainer container f8a6f16f962e3af93a593bb9b39cf3eb4ebd33357ce1480c0a525347d15d041e
  docker.service                                                                           loaded active running Docker Application Container Engine (Rootless)
```

`systemctl --user status docker.service`:

```
● docker.service - Docker Application Container Engine (Rootless)
     Loaded: loaded (/home/fes/.config/systemd/user/docker.service; enabled; preset: enabled)
     Active: active (running) since Mon 2024-11-25 12:09:38 WET; 58s ago
   Main PID: 1885892 (rootlesskit)
      Tasks: 876 (limit: 38354)
     Memory: 925.1M (peak: 925.6M)
        CPU: 42.230s
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/docker.service
             ├─1885892 rootlesskit --state-dir=/run/user/1000/dockerd-rootless --net=slirp4netns --mtu=65520 --slirp4netns-sandbox=auto --slirp4netns-seccomp=auto --disable-host-loopback --port-driver=builtin --copy-up=/etc --copy-up=/run --propagation=rslave /nix/store/4p79yk48>
             ├─1885903 /proc/self/exe --state-dir=/run/user/1000/dockerd-rootless --net=slirp4netns --mtu=65520 --slirp4netns-sandbox=auto --slirp4netns-seccomp=auto --disable-host-loopback --port-driver=builtin --copy-up=/etc --copy-up=/run --propagation=rslave /nix/store/4p79y>
             ├─1885920 slirp4netns --mtu 65520 -r 3 --disable-host-loopback --enable-sandbox --enable-seccomp 1885903 tap0
             ├─1885927 dockerd --config-file=/nix/store/89vny1dkscqgnhb6gqnwh55yz882pci5-daemon.json
             ├─1885950 containerd --config /run/user/1000/docker/containerd/containerd.toml
             ├─1886554 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip 0.0.0.0 -host-port 9443 -container-ip 172.21.0.2 -container-port 9443
             ├─1886578 docker-proxy -container-ip 172.21.0.2 -container-port 9443 -host-ip 127.0.0.1 -host-port 9443 -proto tcp
             ├─1886584 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip 0.0.0.0 -host-port 8443 -container-ip 192.168.208.2 -container-port 8443
             ├─1886586 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip 0.0.0.0 -host-port 6767 -container-ip 172.23.0.2 -container-port 6767
             ├─1886601 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip :: -host-port 9443 -container-ip 172.21.0.2 -container-port 9443
             ├─1886614 docker-proxy -container-ip 192.168.208.2 -container-port 8443 -host-ip 127.0.0.1 -host-port 8443 -proto tcp
             ├─1886616 docker-proxy -container-ip 172.23.0.2 -container-port 6767 -host-ip 127.0.0.1 -host-port 6767 -proto tcp
             ├─1886630 docker-proxy -container-ip 172.21.0.2 -container-port 9443 -host-ip ::1 -host-port 9443 -proto tcp
             ├─1886649 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip 0.0.0.0 -host-port 5055 -container-ip 192.168.64.2 -container-port 5055
             ├─1886651 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip 0.0.0.0 -host-port 2283 -container-ip 172.28.0.2 -container-port 2283
             ├─1886654 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip :: -host-port 6767 -container-ip 172.23.0.2 -container-port 6767
             ├─1886655 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip :: -host-port 8443 -container-ip 192.168.208.2 -container-port 8443
             ├─1886679 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip 0.0.0.0 -host-port 7878 -container-ip 172.31.0.2 -container-port 7878
             ├─1886683 docker-proxy -container-ip 192.168.208.2 -container-port 8443 -host-ip ::1 -host-port 8443 -proto tcp
             ├─1886698 docker-proxy -container-ip 172.23.0.2 -container-port 6767 -host-ip ::1 -host-port 6767 -proto tcp
             ├─1886703 docker-proxy -container-ip 172.31.0.2 -container-port 7878 -host-ip 127.0.0.1 -host-port 7878 -proto tcp
             ├─1886705 docker-proxy -container-ip 192.168.64.2 -container-port 5055 -host-ip 127.0.0.1 -host-port 5055 -proto tcp
             ├─1886709 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip 0.0.0.0 -host-port 9696 -container-ip 172.20.0.2 -container-port 9696
             ├─1886710 docker-proxy -container-ip 172.28.0.2 -container-port 2283 -host-ip 127.0.0.1 -host-port 2283 -proto tcp
             ├─1886746 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip :: -host-port 7878 -container-ip 172.31.0.2 -container-port 7878
             ├─1886747 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip :: -host-port 5055 -container-ip 192.168.64.2 -container-port 5055
             ├─1886757 docker-proxy -container-ip 172.20.0.2 -container-port 9696 -host-ip 127.0.0.1 -host-port 9696 -proto tcp
             ├─1886767 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip :: -host-port 2283 -container-ip 172.28.0.2 -container-port 2283
             ├─1886778 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip :: -host-port 9696 -container-ip 172.20.0.2 -container-port 9696
             ├─1886782 docker-proxy -container-ip 172.31.0.2 -container-port 7878 -host-ip ::1 -host-port 7878 -proto tcp
             ├─1886794 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip 0.0.0.0 -host-port 5001 -container-ip 192.168.128.2 -container-port 5001
             ├─1886796 docker-proxy -container-ip 172.28.0.2 -container-port 2283 -host-ip ::1 -host-port 2283 -proto tcp
             ├─1886805 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip 0.0.0.0 -host-port 8920 -container-ip 192.168.96.2 -container-port 8920
             ├─1886814 docker-proxy -container-ip 172.20.0.2 -container-port 9696 -host-ip ::1 -host-port 9696 -proto tcp
             ├─1886850 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip 0.0.0.0 -host-port 7575 -container-ip 172.19.0.2 -container-port 7575
             ├─1886851 docker-proxy -container-ip 192.168.128.2 -container-port 5001 -host-ip 127.0.0.1 -host-port 5001 -proto tcp
             ├─1886854 docker-proxy -container-ip 192.168.96.2 -container-port 8920 -host-ip 127.0.0.1 -host-port 8920 -proto tcp
             ├─1886855 docker-proxy -container-ip 192.168.64.2 -container-port 5055 -host-ip ::1 -host-port 5055 -proto tcp
             ├─1886858 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip 0.0.0.0 -host-port 8080 -container-ip 192.168.16.2 -container-port 8080
             ├─1886860 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip 0.0.0.0 -host-port 8191 -container-ip 172.29.0.2 -container-port 8191
             ├─1886866 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip 0.0.0.0 -host-port 8989 -container-ip 172.18.0.2 -container-port 8989
             ├─1886883 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip :: -host-port 5001 -container-ip 192.168.128.2 -container-port 5001
             ├─1886888 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip :: -host-port 8920 -container-ip 192.168.96.2 -container-port 8920
             ├─1886903 docker-proxy -container-ip 172.19.0.2 -container-port 7575 -host-ip 127.0.0.1 -host-port 7575 -proto tcp
             ├─1886916 docker-proxy -container-ip 192.168.16.2 -container-port 8080 -host-ip 127.0.0.1 -host-port 8080 -proto tcp
             ├─1886921 docker-proxy -container-ip 172.18.0.2 -container-port 8989 -host-ip 127.0.0.1 -host-port 8989 -proto tcp
             ├─1886926 docker-proxy -container-ip 192.168.128.2 -container-port 5001 -host-ip ::1 -host-port 5001 -proto tcp
             ├─1886929 docker-proxy -container-ip 172.29.0.2 -container-port 8191 -host-ip 127.0.0.1 -host-port 8191 -proto tcp
             ├─1886934 docker-proxy -container-ip 192.168.96.2 -container-port 8920 -host-ip ::1 -host-port 8920 -proto tcp
             ├─1886953 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip :: -host-port 8080 -container-ip 192.168.16.2 -container-port 8080
             ├─1886957 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip :: -host-port 7575 -container-ip 172.19.0.2 -container-port 7575
             ├─1886964 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip :: -host-port 8989 -container-ip 172.18.0.2 -container-port 8989
             ├─1886981 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip :: -host-port 8191 -container-ip 172.29.0.2 -container-port 8191
             ├─1887005 docker-proxy -container-ip 172.19.0.2 -container-port 7575 -host-ip ::1 -host-port 7575 -proto tcp
             ├─1887008 docker-proxy -container-ip 172.18.0.2 -container-port 8989 -host-ip ::1 -host-port 8989 -proto tcp
             ├─1887012 docker-proxy -container-ip 192.168.16.2 -container-port 8080 -host-ip ::1 -host-port 8080 -proto tcp
             ├─1887015 docker-proxy -container-ip 172.29.0.2 -container-port 8191 -host-ip ::1 -host-port 8191 -proto tcp
             ├─1887052 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip 0.0.0.0 -host-port 8096 -container-ip 192.168.96.2 -container-port 8096
             ├─1887060 docker-proxy -container-ip 192.168.96.2 -container-port 8096 -host-ip 127.0.0.1 -host-port 8096 -proto tcp
             ├─1887063 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip 0.0.0.0 -host-port 6881 -container-ip 192.168.16.2 -container-port 6881
             ├─1887070 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip :: -host-port 8096 -container-ip 192.168.96.2 -container-port 8096
             ├─1887081 docker-proxy -container-ip 192.168.16.2 -container-port 6881 -host-ip 127.0.0.1 -host-port 6881 -proto tcp
             ├─1887084 docker-proxy -container-ip 192.168.96.2 -container-port 8096 -host-ip ::1 -host-port 8096 -proto tcp
             ├─1887097 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto tcp -host-ip :: -host-port 6881 -container-ip 192.168.16.2 -container-port 6881
             ├─1887107 docker-proxy -container-ip 192.168.16.2 -container-port 6881 -host-ip ::1 -host-port 6881 -proto tcp
             ├─1887124 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto udp -host-ip 0.0.0.0 -host-port 7359 -container-ip 192.168.96.2 -container-port 7359
             ├─1887132 docker-proxy -container-ip 192.168.96.2 -container-port 7359 -host-ip 127.0.0.1 -host-port 7359 -proto udp
             ├─1887140 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto udp -host-ip :: -host-port 7359 -container-ip 192.168.96.2 -container-port 7359
             ├─1887148 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto udp -host-ip 0.0.0.0 -host-port 6881 -container-ip 192.168.16.2 -container-port 6881
             ├─1887149 docker-proxy -container-ip 192.168.96.2 -container-port 7359 -host-ip ::1 -host-port 7359 -proto udp
             ├─1887165 docker-proxy -container-ip 192.168.16.2 -container-port 6881 -host-ip 127.0.0.1 -host-port 6881 -proto udp
             ├─1887175 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto udp -host-ip :: -host-port 6881 -container-ip 192.168.16.2 -container-port 6881
             ├─1887185 docker-proxy -container-ip 192.168.16.2 -container-port 6881 -host-ip ::1 -host-port 6881 -proto udp
             ├─1887197 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto udp -host-ip 0.0.0.0 -host-port 1900 -container-ip 192.168.96.2 -container-port 1900
             ├─1887203 docker-proxy -container-ip 192.168.96.2 -container-port 1900 -host-ip 127.0.0.1 -host-port 1900 -proto udp
             ├─1887217 /nix/store/qj4cndh3bvwgjiwpshsywjip4b04m5v9-rootlesskit-2.0.2/bin/rootlesskit-docker-proxy -proto udp -host-ip :: -host-port 1900 -container-ip 192.168.96.2 -container-port 1900
             ├─1887224 docker-proxy -container-ip 192.168.96.2 -container-port 1900 -host-ip ::1 -host-port 1900 -proto udp
             ├─1887274 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id 72b6e8957f1e1ce9b31e242354791ad66e05192895e205462d39ff312fae61ac -address /run/user/1000/docker/containerd/containerd.sock
             ├─1887275 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id 6c12d8bf71c775d3ea8bafd99438535e9c8af3299c0b56c3496f4778132b3c9a -address /run/user/1000/docker/containerd/containerd.sock
             ├─1887276 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id 9b062961ee0564617f46944508cb58165878ec37df09e9c19526920636e2a62c -address /run/user/1000/docker/containerd/containerd.sock
             ├─1887293 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id 9f7d25c9ce6f6e0366e5622d909e869fedc542429fcff4eaf134762b9ca2834c -address /run/user/1000/docker/containerd/containerd.sock
             ├─1887350 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id 01b27f38970b685be254e2440e8830bf9076972353b69409e268b55cc22b5b4c -address /run/user/1000/docker/containerd/containerd.sock
             ├─1887435 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id 64cc9d2187b09d7ebe4a20c9c9d6c93b4950b4c7a5736c7fc81408b8e201b556 -address /run/user/1000/docker/containerd/containerd.sock
             ├─1887504 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id 0490b576e9c407d6ce200508d333635340a535cf4a3c2823dcbb1d7f6da83d51 -address /run/user/1000/docker/containerd/containerd.sock
             ├─1887522 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id 6e978b18f6556037188f08c46e3fd7e12a571b08ecf6f6feb12fce9453fa187e -address /run/user/1000/docker/containerd/containerd.sock
             ├─1887533 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id 2d2adfefc962b28893d80b1cb7ee6ed1d4a38e5476ae743dd527bfc73a0d729c -address /run/user/1000/docker/containerd/containerd.sock
             ├─1887564 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id b17543e115a6c31897dfc2e4c58c7e234f3bb336d3a8a01be829fc3e0dc451e3 -address /run/user/1000/docker/containerd/containerd.sock
             ├─1887591 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id 34121cb7daa3bc8603f625728b1b2f0dbc56ac13a566c5df2b11f62041089c2b -address /run/user/1000/docker/containerd/containerd.sock
             ├─1887630 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id f8a6f16f962e3af93a593bb9b39cf3eb4ebd33357ce1480c0a525347d15d041e -address /run/user/1000/docker/containerd/containerd.sock
             ├─1887673 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id 179a18cb8d88a5ddc9004d34b0e90e19b21588f80f65190ac427d7c28d01a4b2 -address /run/user/1000/docker/containerd/containerd.sock
             ├─1887730 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id 79a4073a5ad19b1a68b1c9a09fd3a2e12e879183a4364acb62d3eaeb0c7f35d6 -address /run/user/1000/docker/containerd/containerd.sock
             ├─1887734 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id 86c489c7fc586ed0b531d1daba9a8b54e175753318d5c91057a6021858e60da1 -address /run/user/1000/docker/containerd/containerd.sock
             └─1887773 /nix/store/c0dmvjyy8g2hls6mvkylvs3bijrz0sw3-docker-containerd-25.0.6/bin/containerd-shim-runc-v2 -namespace moby -id e999330da2e50c4d03c70fa26e8d457976f928f60e71ebae6cb7fe8f31d279fa -address /run/user/1000/docker/containerd/containerd.sock

nov 25 12:09:36 fes dockerd-rootless[1885950]: time="2024-11-25T12:09:36.741432950Z" level=info msg="loading plugin \"io.containerd.internal.v1.shutdown\"..." runtime=io.containerd.runc.v2 type=io.containerd.internal.v1
nov 25 12:09:36 fes dockerd-rootless[1885950]: time="2024-11-25T12:09:36.741512971Z" level=info msg="loading plugin \"io.containerd.ttrpc.v1.task\"..." runtime=io.containerd.runc.v2 type=io.containerd.ttrpc.v1
nov 25 12:09:36 fes dockerd-rootless[1885950]: time="2024-11-25T12:09:36.741663108Z" level=info msg="loading plugin \"io.containerd.ttrpc.v1.pause\"..." runtime=io.containerd.runc.v2 type=io.containerd.ttrpc.v1
nov 25 12:09:37 fes dockerd-rootless[1885927]: time="2024-11-25T12:09:37.587794705Z" level=info msg="Loading containers: done."
nov 25 12:09:37 fes dockerd-rootless[1885927]: time="2024-11-25T12:09:37.604310952Z" level=warning msg="Not using native diff for overlay2, this may cause degraded performance for building images: running in a user namespace" storage-driver=overlay2
nov 25 12:09:37 fes dockerd-rootless[1885927]: time="2024-11-25T12:09:37.604601792Z" level=warning msg="WARNING: No cpuset support"
nov 25 12:09:37 fes dockerd-rootless[1885927]: time="2024-11-25T12:09:37.604631552Z" level=info msg="Docker daemon" commit=v25.0.6 containerd-snapshotter=false storage-driver=overlay2 version=25.0.6
nov 25 12:09:37 fes dockerd-rootless[1885927]: time="2024-11-25T12:09:37.604707972Z" level=info msg="Daemon has completed initialization"
nov 25 12:09:38 fes dockerd-rootless[1885927]: time="2024-11-25T12:09:38.089974026Z" level=info msg="API listen on /run/user/1000/docker.sock"
nov 25 12:09:38 fes systemd[881]: Started Docker Application Container Engine (Rootless).
```

and finally `cat $conf`:

```
{}
```

It doesn't match :/
