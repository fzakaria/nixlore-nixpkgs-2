From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Thu, 03 Sep 2020 00:53:21 +0000
Message-ID: <91121.r481411573@nixpkgs.nixlore.dev>
In-Reply-To: <91121@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#pullrequestreview-481411573
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to see all the work here get put into NixOS

I did get a failure when running the tests:
  Failure log
```
webserver: must succeed: ( journalctl -fu nginx -n18 & ) | grep -q SIGHUP
webserver # [   13.477736] nginx[774]: 2020/09/03 00:49:13 [warn] 774#774: could not build optimal types_hash, you should increase either types_hash_max_size: 1024 or types_hash_bucket_size: 64; ignoring types_hash_bucket_size
webserver # [   13.481937] nginx[774]: 2020/09/03 00:49:13 [notice] 774#774: using the "epoll" event method
webserver # [   13.485993] nginx[774]: 2020/09/03 00:49:13 [notice] 774#774: start worker processes
webserver # [   13.487407] nginx[774]: 2020/09/03 00:49:13 [notice] 774#774: start worker process 999
(0.02 seconds)
webserver: must succeed: ( journalctl -fu nginx -n10 & ) | grep -q SIGCHLD
webserver # [   13.582884] nginx[970]: 2020/09/03 00:49:14 [notice] 970#970: gracefully shutting down
webserver # [   13.584095] nginx[970]: 2020/09/03 00:49:14 [notice] 970#970: exiting
webserver # [   13.584932] nginx[970]: 2020/09/03 00:49:14 [notice] 970#970: exit
webserver # [   13.587949] nginx[774]: 2020/09/03 00:49:14 [notice] 774#774: signal 17 (SIGCHLD) received from 970
webserver # [   13.588986] nginx[774]: 2020/09/03 00:49:14 [notice] 774#774: worker process 970 exited with code 0
webserver # [   13.590014] nginx[774]: 2020/09/03 00:49:14 [notice] 774#774: signal 29 (SIGIO) received
(0.59 seconds)
webserver: must succeed: openssl x509 -noout -issuer -in /var/lib/acme/a.example.test/cert.pem                   | tee /proc/self/fd/2                   | cut -d'=' -f2-                   | grep "$(openssl x509 -noout -subject -in /var/lib/acme/a.example.test/chain.pem                   | cut -d'=' -f2-)"                   | grep -i 'pebble'

webserver # > issuer=CN = minica root ca 4adda9
webserver: output:
Test "Can reload nginx when timer triggers renewal" failed with error: "command `openssl x509 -noout -issuer -in /var/lib/acme/a.example.test/cert.pem                   | tee /proc/self/fd/2                   | cut -d'=' -f2-                   | grep "$(openssl x509 -noout -subject -in /var/lib/acme/a.example.test/chain.pem                   | cut -d'=' -f2-)"                   | grep -i 'pebble'
                ` failed (exit code 1)"
error:
Traceback (most recent call last):
  File "/nix/store/b16xwvxysgzxf2cv815qsinjlmhmpn0m-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 898, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 115, in <module>
  File "<string>", line 41, in check_issuer
  File "/nix/store/b16xwvxysgzxf2cv815qsinjlmhmpn0m-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 421, in succeed
    raise Exception(
Exception: command `openssl x509 -noout -issuer -in /var/lib/acme/a.example.test/cert.pem                   | tee /proc/self/fd/2                   | cut -d'=' -f2-                   | grep "$(openssl x509 -noout -subject -in /var/lib/acme/a.example.test/chain.pem                   | cut -d'=' -f2-)"                   | grep -i 'pebble'
                ` failed (exit code 1)
cleaning up
killing acme (pid 51)
killing client (pid 9)
killing dnsserver (pid 21)
killing webserver (pid 63)
(0.00 seconds)
```
others which I think have an interest in this, or at least more domain knowledge than I do
cc @grahamc @flokli  @Mic92 @lheckemann
