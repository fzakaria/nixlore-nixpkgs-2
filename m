From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin: HTTPS for homepage and updateScript
Date: Sun, 10 Jul 2022 21:50:47 +0000
Message-ID: <140658.c1179806173@nixpkgs.nixlore.dev>
In-Reply-To: <140658@nixpkgs.nixlore.dev>
References: <140658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140658#issuecomment-1179806173
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe that obscure `xidel` tool should finally be replaced with something like this:
```sh
curl --silent -o "$HOME/index.html" "$url"

xmllint --html --xpath '//a/text()' "$HOME/index.html" | \
  ...
```
This code would require `libxml2.bin` instead of `xidel`.
