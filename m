From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3Relx: link executables to bin dir and remove unnecessary dependency
Date: Thu, 03 Jun 2021 11:11:49 +0000
Message-ID: <124779.c853789271@nixpkgs.nixlore.dev>
In-Reply-To: <124779@nixpkgs.nixlore.dev>
References: <124779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124779#issuecomment-853789271
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I tested the same fix in mixRelease (adapted).
It correctly removes the reference to erlang in the output files. When I grep for erlang, it does not show the path to erlang used to compile.
However, when I try `nix-store -q --tree ./result` I still see the reference to erlang.
What do you get when you run the same command on a compiled rebar dependency. Does it still show you the reference to erlang?
Also, interesting enough, it does not reduce closure size (for mixRelease). Did you verify that the closure size was reduced?

What I did exactly was to add
```
    # removing unused erlang reference from resulting derivation to reduce
    # closure size
    for dir in $out/erts-*; do
      echo "ERTS found in $dir - removing references to erlang to reduce closure size"
      for file in $dir/bin/{erl,start}; do
        sed -i -e "s|${erlang}/lib/erlang|''${dir/\/erts-*/}|g" "$file"
      done
    done
```
to the fixupPhase
