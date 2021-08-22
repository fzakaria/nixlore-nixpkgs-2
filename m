From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bitwig Studio 4.0.1: can't open gtk file dialog
Date: Sun, 22 Aug 2021 07:33:07 +0000
Message-ID: <133554.c903227055@nixpkgs.nixlore.dev>
In-Reply-To: <133554@nixpkgs.nixlore.dev>
References: <133554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133554#issuecomment-903227055
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for having a look into this. I guess we should fix the embedded JDK as it's the way how it is shipped and it should be a compatible version.

I tried to add 
```
    find $out -type f -executable \
      -not -name '*.so.*' \
      -not -name '*.so' \
      -not -name '*.jar' \
      -not -name 'jspawnhelper' \
      -not -path '*/resources/*' | \
```
to `bitwig-studio4.nix` which does not improve the situation.
