From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] task-spooler: init at 1.0.1
Date: Tue, 22 Dec 2020 21:03:37 +0000
Message-ID: <107381.c749775201@nixpkgs.nixlore.dev>
In-Reply-To: <107381@nixpkgs.nixlore.dev>
References: <107381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107381#issuecomment-749775201
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can have an attribute in task-spooler that applies the patches?
```
let attrs = {
name =..

...
  passthru = {
    inherit tsp;
  } 
};
tsp = stdenv.mkDerivation ({ attrs } // { patches = ..});
in stdenv.mkDerivation attrs;
```

And you can install ts.tsp.
