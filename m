From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.6.4 -> 2.7.2
Date: Thu, 03 Aug 2023 02:40:02 +0000
Message-ID: <246859.c1663211560@nixpkgs.nixlore.dev>
In-Reply-To: <246859@nixpkgs.nixlore.dev>
References: <246859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246859#issuecomment-1663211560
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg seems to be failing with
```
 > (finished: must succeed: curl --fail -v 'http://localhost/example.html' 2>&1 | sed -n -e "s/^< [Ee][Tt][Aa][Gg]: *//p", in 0.05 seconds)
       > webserver: must succeed: curl --fail --silent --show-error -o /dev/null -w "%{http_code}" --head -H 'If-None-Match: ' http://localhost/example.html
       > (finished: must succeed: curl --fail --silent --show-error -o /dev/null -w "%{http_code}" --head -H 'If-None-Match: ' http://localhost/example.html, in 0.02 seconds)
       > Test "check ETag if serving Nix store paths" failed with error: "HTTP code is 200, expected 304"
       > cleanup
       > kill machine (pid 8)
       > webserver # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/bin/python3.10)
       > (finished: cleanup, in 0.02 seconds)
       > kill vlan (pid 7)
       For full logs, run 'nix log /nix/store/j2p46rvjq0xyx4cnid13qbggsvrv0smc-vm-test-run-caddy.drv'.
```
I'm not the one who wrote that test, I just saw this and thought outlining it might help.
