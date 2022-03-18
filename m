From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuild: 3.7.0 -> 3.9.0
Date: Fri, 18 Mar 2022 16:22:10 +0000
Message-ID: <163248.c1072573064@nixpkgs.nixlore.dev>
In-Reply-To: <163248@nixpkgs.nixlore.dev>
References: <163248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163248#issuecomment-1072573064
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep you're right apk-tools is missing. Should we wrap it as a dependency with:
```
wrapProgram $out/bin/abuild \
  --prefix PATH : ${lib.makeBinPath [ apk-tools ]}
```
?
