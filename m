From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Asterisk failed after upgrade from 22.05 to 22.11
Date: Wed, 19 Apr 2023 10:29:46 +0000
Message-ID: <208165.c1514500889@nixpkgs.nixlore.dev>
In-Reply-To: <208165@nixpkgs.nixlore.dev>
References: <208165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208165#issuecomment-1514500889
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's the code that sets up the dirs:

```
        # Copy skeleton directory tree to /var
        for d in '${varlibdir}' '${spooldir}' '${logdir}'; do
          # TODO: Make exceptions for /var directories that likely should be updated
          if [ ! -e "$d" ]; then
            mkdir -p "$d"
            cp --recursive ${cfg.package}/"$d"/* "$d"/
            chown --recursive ${asteriskUser}:${asteriskGroup} "$d"
            find "$d" -type d | xargs chmod 0755
          fi
        done
```

note the todo :)

[for the next asterisk upgrade](https://github.com/NixOS/nixpkgs/pull/227039), I've added a release note
