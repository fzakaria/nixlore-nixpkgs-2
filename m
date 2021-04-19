From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test/prometheus-exporters/bird: fix race condition
Date: Mon, 19 Apr 2021 20:07:31 +0000
Message-ID: <119498.c822750489@nixpkgs.nixlore.dev>
In-Reply-To: <119498@nixpkgs.nixlore.dev>
References: <119498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119498#issuecomment-822750489
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt did the test pass for you? Locally it's hanging with:

```
bird # [  152.440867] bird_exporter[753]: time="2021-04-19T20:06:34Z" level=error msg="dial unix /var/run/bird.ctl: connect: connection refused" source="metric_collector.go:84"
bird # [  153.456306] bird_exporter[753]: time="2021-04-19T20:06:35Z" level=error msg="dial unix /var/run/bird.ctl: connect: connection refused" source="metric_collector.go:84"
bird # [  154.471430] bird_exporter[753]: time="2021-04-19T20:06:36Z" level=error msg="dial unix /var/run/bird.ctl: connect: connection refused" source="metric_collector.go:84"
bird # [  155.487275] bird_exporter[753]: time="2021-04-19T20:06:37Z" level=error msg="dial unix /var/run/bird.ctl: connect: connection refused" source="metric_collector.go:84"
bird # [  156.502348] bird_exporter[753]: time="2021-04-19T20:06:38Z" level=error msg="dial unix /var/run/bird.ctl: connect: connection refused" source="metric_collector.go:84"
```

Though I probably wasn't patient enough :)
