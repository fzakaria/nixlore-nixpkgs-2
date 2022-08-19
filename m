From: "crinklywrappr" <crinklywrappr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Fri, 19 Aug 2022 20:00:08 +0000
Message-ID: <168092.c1221049186@nixpkgs.nixlore.dev>
In-Reply-To: <168092@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#issuecomment-1221049186
X-GitHub-Login: crinklywrappr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are a few things from the logs which stand out.

```
Aug 19 14:55:28 hyperion warp-svc[5536]: 2022-08-19T19:55:28.256Z  WARN warp::warp::connectivity_check: Tunnel trace failed error=reqwest::Error { kind: Request, url: Url { scheme: "https", cannot_be_a_base: false, username: "", password: None, host: Some(Domain("connectivity.cloudflareclient.com")), port: None, path: "/cdn-cgi/trace", query: None, fragment: None }, source: TimedOut }
Aug 19 14:55:28 hyperion warp-svc[5536]: 2022-08-19T19:55:28.256Z DEBUG warp::warp: Trace status: BadTunnel
Aug 19 14:55:28 hyperion warp-svc[5536]: 2022-08-19T19:55:28.256Z DEBUG warp::warp: Connect finished Err(Custom { kind: NotConnected, error: "Trace in tunnel failed" })
Aug 19 14:55:28 hyperion warp-svc[5536]: 2022-08-19T19:55:28.256Z  WARN main_loop: warp::warp_service: Tunnel connection experienced error error=Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
```

```
Aug 19 14:55:33 hyperion warp-svc[5536]: Os { code: 2022-08-19T19:55:33.556Z DEBUG warp::warp::happy_eyeballs: Happy eyeballs to [2606:4700:100::a29f:c10a]:2408 failed: Os { code: 101, kind: NetworkUnreachable, message: "Network is unreachable" }
Aug 19 14:55:33 hyperion warp-svc[5536]: 101, kind: NetworkUnreachable, message: "Network is unreachable" }
```

(☝🏻  I'm unaware of any config asking it to use ipv6)

```
Aug 19 14:55:35 hyperion warp-svc[5536]: 2022-08-19T19:55:35.170Z DEBUG network_info::linux: unable to detect how system dns is managed
```
(☝🏻 I'm using NetworkManager for DNS management)
