From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: fixup awk references
Date: Mon, 06 Jul 2020 07:23:26 +0000
Message-ID: <92229.r442830594@nixpkgs.nixlore.dev>
In-Reply-To: <92229@nixpkgs.nixlore.dev>
References: <92229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92229#pullrequestreview-442830594
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The included completions still use global awk:

```
$ grep -r " awk" results/fish/share/fish/completions/ | tail -n3
results/fish/share/fish/completions/heroku.fish:    heroku domains | awk '{if (NR>1) print $1}'
results/fish/share/fish/completions/heroku.fish:    heroku ps | awk -F':' '{if (NR>1) print $1}'
results/fish/share/fish/completions/heroku.fish:    heroku releases | awk '{if (NR>1) print $1}'
```
