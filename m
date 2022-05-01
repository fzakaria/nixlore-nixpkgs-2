From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: nginx-http3 test
Date: Sun, 01 May 2022 20:07:07 +0000
Message-ID: <169105.c1114324440@nixpkgs.nixlore.dev>
In-Reply-To: <169105@nixpkgs.nixlore.dev>
References: <169105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169105#issuecomment-1114324440
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi works for me:
```
nix-build nixos/tests/nginx-http3.nix
...
client: must succeed: curl --verbose --http3 --user-agent 'Curl test 3.0' https://site.local
client #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
client #                                  Dload  Upload   Total   Spent    Left  Speed
client #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0*   Trying 192.168.2.102:443...
client # * Connect socket 5 over QUIC to 192.168.2.102:443
client # *  CAfile: /etc/ssl/certs/ca-certificates.crt
client # *  CApath: none
client #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0*  subjectAltName: host "site.local" matched cert's "site.local"
client # * Verified certificate just fine
client # * Connected to site.local () port 443 (#0)
client # * h2h3 [:method: GET]
client # * h2h3 [:path: /]
client # * h2h3 [:scheme: https]
client # * h2h3 [:authority: site.local]
client # * h2h3 [user-agent: Curl test 3.0]
client # * h2h3 [accept: */*]
client # * Using HTTP/3 Stream ID: 0 (easy handle 0x234c840)
client # > GET / HTTP/3
client # > Host: site.local
client # > user-agent: Curl test 3.0
client # > accept: */*
client # >
client # < HTTP/3 200
client # < server: nginx
client # < date: Sun, 01 May 2022 20:05:12 GMT
client # < content-type: text/html
client # < content-length: 39
client # < etag: "4661zjkxbbr39lnzwzgyh7j46gcqs73a"
client # < alt-svc: h3=":443"; ma=86400
client # < accept-ranges: bytes
client # <
client # { [39 bytes data]
client # 100    39  100    39    0     0     87      0 --:--:-- --:--:-- --:--:--    87
client # * Connection #0 to host site.local left intact
(finished: must succeed: curl --verbose --http3 --user-agent 'Curl test 3.0' https://site.local, in 0.51 seconds)
server: must succeed: cat /var/log/nginx/access.log | grep 'Curl test 3.0'

...
```
