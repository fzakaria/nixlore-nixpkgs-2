From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 2.4.3 -> 2.4.5
Date: Sun, 21 Feb 2021 08:04:06 +0000
Message-ID: <113878.c782817274@nixpkgs.nixlore.dev>
In-Reply-To: <113878@nixpkgs.nixlore.dev>
References: <113878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113878#issuecomment-782817274
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, no. One test fails.
```
[nix-shell:~/.cache/nixpkgs-review/pr-113878-1]$ nix-build nixpkgs/nixos/tests/traefik.nix
...
traefik # [   16.605144] dhcpcd[726]: veth3aa29b9: soliciting a DHCP lease
Check that a container can be reached via Traefik
client: must succeed: curl -sSf -H Host:nginx.traefik.test http://traefik/
client # curl: (22) The requested URL returned error: 404 Not Found
client: output:
Test "Check that a container can be reached via Traefik" failed with error: "command `curl -sSf -H Host:nginx.traefik.test http://traefik/` failed (exit code 22)"
error:
Traceback (most recent call last):
  File "/nix/store/c0zxi1j4ch5c0v446k4m31crx4npkb82-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 897, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 13, in <module>
  File "/nix/store/c0zxi1j4ch5c0v446k4m31crx4npkb82-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 422, in succeed
    raise Exception(
Exception: command `curl -sSf -H Host:nginx.traefik.test http://traefik/` failed (exit code 22)
```
The second time it passes:
```
Check that a container can be reached via Traefik
client: must succeed: curl -sSf -H Host:nginx.traefik.test http://traefik/
traefik # [   16.630064] 9d3fb07985a7[529]: 172.17.0.1 - - [21/Feb/2021:07:53:40 +0000] "GET / HTTP/1.1" 200 52 "-" "curl/7.74.0
```
Then i have to remove the result to test again. The first test fails again and the second passes. I think that should never happen.

That problem does not exist on master. I ran the test successful 3 times in a row.
