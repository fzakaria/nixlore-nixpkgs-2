From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlang 0.2.2 is broken
Date: Tue, 27 Jul 2021 10:27:43 +0000
Message-ID: <131539.c887398319@nixpkgs.nixlore.dev>
In-Reply-To: <131539@nixpkgs.nixlore.dev>
References: <131539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131539#issuecomment-887398319
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I tested during my earlier vlang PR was the compilation of files, which still seem to work.
Maybe we should add a checkPhase to the derivation like so:

```nix
doCheck = true;
checkPhase = ''
  runHook preCheck
  echo 'println("hello world")' > hello.v
  $out/bin/v hello.v
  ./hello
  runHook postCheck
'';
```

Of course we could/should also check the repl.
