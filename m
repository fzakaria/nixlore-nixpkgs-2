From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make epmd optionnal with Pleroma service
Date: Sun, 05 Sep 2021 02:49:27 +0000
Message-ID: <136405.c913075599@nixpkgs.nixlore.dev>
In-Reply-To: <136405@nixpkgs.nixlore.dev>
References: <136405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136405#issuecomment-913075599
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry my sentence wasn't super clear.

I think we should keep using the `services.epmd.enable = true;`, just not add an option for it (since in every case this will be using epmd).

And this will need something in the postBuild phase of pleroma, something like
```
  postBuild = ''
     # disable starting epmd from pleroma, in the module this uses the epmd service
    echo "-start_epmd false" >> rel/vm.args.eex
  '';
```

The last concern that I had was that epmd by default requires ipv6, I don't know if this will be a problem for people.
It could be changed or we could even add a parameter, but I don't know if it's really useful to people at this point.
