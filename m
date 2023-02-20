From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS channels very slow on IPv6 network
Date: Mon, 20 Feb 2023 20:36:38 +0000
Message-ID: <217137.c1437519536@nixpkgs.nixlore.dev>
In-Reply-To: <217137@nixpkgs.nixlore.dev>
References: <217137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217137#issuecomment-1437519536
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although I am in Helsinki, the IPs are from Los Angeles (??)
```
❯  curl ipinfo.io/2a04:4e42:400::729
{
  "ip": "2a04:4e42:400::729",
  "city": "San Jose",
  "region": "California",
  "country": "US",
  "loc": "37.3394,-121.8950",
  "org": "AS54113 Fastly, Inc.",
  "postal": "95103",
  "timezone": "America/Los_Angeles",
  "readme": "https://ipinfo.io/missingauth"
}
```

While your one resolves to Amsterdam (IP taken from your post with `host` command)
```
❯  curl ipinfo.io/2a04:4e42:8e::729
{
  "ip": "2a04:4e42:8e::729",
  "city": "Amsterdam",
  "region": "North Holland",
  "country": "NL",
  "loc": "52.3740,4.8897",
  "org": "AS54113 Fastly, Inc.",
  "postal": "1012",
  "timezone": "Europe/Amsterdam",
  "readme": "https://ipinfo.io/missingauth"
}
```

```
❯  seq 10 | xargs -I{} zsh -c "time curl -s -6 https://channels.nixos.org/nixos-unstable &" 2>&1 | awk '{sum+=$11}END{print "HTTPS IPv6="sum/NR}'; seq 10 | xargs -I{} zsh -c "time curl -s -4 https://channels.nixos.org/nixos-unstable &" 2>&1 | awk '{sum+=$11}END{print "HTTPS IPv4="sum/NR}'; seq 10 | xargs -I{} zsh -c "time curl -s -6 http://channels.nixos.org/nixos-unstable &" 2>&1 | awk '{sum+=$11}END{print "HTTP IPv6="sum/NR}'; seq 10 | xargs -I{} zsh -c "time curl -s -4 http://channels.nixos.org/nixos-unstable &" 2>&1 | awk '{sum+=$11}END{print "HTTP IPv4="sum/NR}';
HTTPS IPv6=0.2703
HTTPS IPv4=0.2685
HTTP IPv6=0.1357
HTTP IPv4=0.1675
```

I also added `https://channels.nixos.org/nixos-unstable`  to probes from (Amsterdam, Paris, London and Frankfurt) so I get graphs over time, it is probing with IPv6 every 60s since now. Report back when you notice another ocurrance of delay, we can compare.
