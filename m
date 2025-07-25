From: "Dmole" <Dmole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not obvious how to remove nano
Date: Fri, 25 Jul 2025 11:59:10 +0000
Message-ID: <195795.c3117521271@nixpkgs.nixlore.dev>
In-Reply-To: <195795@nixpkgs.nixlore.dev>
References: <195795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195795#issuecomment-3117521271
X-GitHub-Login: Dmole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the first google hit and it does not show how to remove nano :/

Edit: looks like nono is the only program that defaults to enabled;
```
while read P ; do
    D="$(nixos-option programs.$P.enable 2>/dev/null | grep -A 1 Default | tail -n 1)";
    if echo "$D" | grep -q "true" ; then
        echo "$P";
    fi;
done < <(nixos-option programs)
```
