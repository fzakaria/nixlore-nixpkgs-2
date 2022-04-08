From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update http3 libraries
Date: Fri, 08 Apr 2022 12:00:09 +0000
Message-ID: <167656.c1092786573@nixpkgs.nixlore.dev>
In-Reply-To: <167656@nixpkgs.nixlore.dev>
References: <167656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167656#issuecomment-1092786573
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In master branch either doesn't work...
If use `--cafile`, then it works:
```
curl --http3 --cacert /etc/ssl/certs/ca-bundle.crt -v https://cloudflare.com
*   Trying 2606:4700::6810:85e5:443...
* Connect socket 5 over QUIC to 2606:4700::6810:85e5:443
*  CAfile: /etc/ssl/certs/ca-bundle.crt
*  CApath: none
*   Trying 104.16.132.229:443...
* Connect socket 6 over QUIC to 104.16.132.229:443
*  CAfile: /etc/ssl/certs/ca-bundle.crt
*  CApath: none
*  subjectAltName: host "cloudflare.com" matched cert's "cloudflare.com"
* Verified certificate just fine
* Connected to cloudflare.com () port 443 (#0)
* h2h3 [:method: GET]
* h2h3 [:path: /]
* h2h3 [:scheme: https]
* h2h3 [:authority: cloudflare.com]
* h2h3 [user-agent: curl/7.82.0]
* h2h3 [accept: */*]
* Using HTTP/3 Stream ID: 0 (easy handle 0x627a5c8c3800)
> GET / HTTP/3
> Host: cloudflare.com
> user-agent: curl/7.82.0
> accept: */*
...
```
