From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `evscript` is not installed with setuid
Date: Sat, 24 Sep 2022 18:40:39 +0000
Message-ID: <192756.c1257040707@nixpkgs.nixlore.dev>
In-Reply-To: <192756@nixpkgs.nixlore.dev>
References: <192756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192756#issuecomment-1257040707
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it worked like a charm. Just for future reference, adding this made it work:
```nix
security.wrapper.evscript = {
    setuid = true;
    owner = "root";
    group = "root";
    source = "${pkgs.evscript}/bin/evscript";
};
```
Incidentally, a note about this on the package description would probably be an effective "workaround".
