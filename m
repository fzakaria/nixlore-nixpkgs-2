From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 2.4.3 -> 2.4.5
Date: Mon, 08 Mar 2021 11:26:30 +0000
Message-ID: <113878.c792690659@nixpkgs.nixlore.dev>
In-Reply-To: <113878@nixpkgs.nixlore.dev>
References: <113878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113878#issuecomment-792690659
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a timing failure to me - especially since I can reproduce it on current master. Introducing a `wait_until_succeeds` for the curl, or even just a short sleep makes this problem not reproducible to me, e.g.:
```
client: waiting for success: curl -sSf -H Host:nginx.traefik.test http://traefik
client # curl: (22) The requested URL returned error: 404 Not Found
traefik # [   26.299894] c564e47bdead[619]: 172.17.0.1 - - [07/Mar/2021:15:25:13 +0000] "GET / HTTP/1.1" 200 52 "-" "curl/7.74.0"
(1.54 seconds)
Check that a container can be reached via Traefik
client: must succeed: curl -sSf -H Host:nginx.traefik.test http://traefik/
traefik # [   26.342905] c564e47bdead[619]: 172.17.0.1 - - [07/Mar/2021:15:25:13 +0000] "GET / HTTP/1.1" 200 52 "-" "curl/7.74.0"
```

Not sure what the proper way of fixing this is, a wait for success kinda defeats the point of this being a test, and adding a `sleep 1` just feels like a cheap trick :woman_shrugging:
