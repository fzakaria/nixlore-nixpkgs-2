From: "hectorj" <hectorj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-consul-exporter: 0.8.0 -> 0.9.0
Date: Sun, 04 Dec 2022 14:35:59 +0000
Message-ID: <204055.c1336428091@nixpkgs.nixlore.dev>
In-Reply-To: <204055@nixpkgs.nixlore.dev>
References: <204055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204055#issuecomment-1336428091
X-GitHub-Login: hectorj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested roughly this way:
```bash
nix-shell -p curl prometheus-consul-exporter -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/a45c3e9b51fa39fa29246b076fa8654adb42a4ab.tar.gz --run "$(cat << 'EOF'
consul_exporter  --consul.server="http://127.0.0.1:8500" --web.listen-address=127.0.0.1:9107 > /tmp/consul_exporter.log 2>&1 &
exporter_PID=$!
curl http://127.0.0.1:9107/metrics
kill $exporter_PID
EOF
)"
```
It builds, it starts, and it answers http requests. LGTM

Note : in the exported metrics, `consul_exporter_build_info{branch="",goversion="go1.19.3",revision="",version=""} 1` does not have the version information. But this isn't new.
