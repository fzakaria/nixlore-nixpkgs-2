From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Fri, 30 Apr 2021 02:24:35 +0000
Message-ID: <106465.rc623543153@nixpkgs.nixlore.dev>
In-Reply-To: <106465.rc622751308@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.rc622751308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r623543153
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpnc-scripts/default.nix b/pkgs/tools/networking/vpnc-scripts/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      --replace "which" "type -P" \
> +      --replace "/sbin/resolvconf" "${openresolv}/bin/resolvconf"
> +
> +    wrapProgram $out/bin/vpnc-script \
> +      --set OS ${os} \
> +      --prefix PATH : "${lib.makeBinPath [ nettools gawk openresolv coreutils gnugrep ]}"
> +  '';
> +

Hm, I thought it was because the script couldn't determine the value of `$OS` on its own.  But re-reading, it unconditionally does:

```
OS="`uname -s`"
```

... so it seems useless.  I'll take it out and make sure it still works.
