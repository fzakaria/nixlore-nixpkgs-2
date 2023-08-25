From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phog: init at 0.1.3
Date: Fri, 25 Aug 2023 01:13:19 +0000
Message-ID: <251249.c1692615115@nixpkgs.nixlore.dev>
In-Reply-To: <251249@nixpkgs.nixlore.dev>
References: <251249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251249#issuecomment-1692615115
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`phog` has an additional runtime dependency on bash and squeekboard, seen [here](https://gitlab.com/mobian1/phog/-/blob/main/data/phog.in?ref_type=heads#L47).

~~you'll want to add `makeWrapper` to `nativeBuildInputs` and then invoke it during postInstall:~~ **edit**: don't use wrapProgram for this, use the `gappsWrapperArgs` further below.
```nix
postInstall = ''
  wrapProgram $out/bin/phog --prefix PATH : ${lib.makeBinPath [ bash squeekboard ]}
'';
```
