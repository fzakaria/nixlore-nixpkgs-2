From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: fix mailto-vulnerability
Date: Tue, 18 Aug 2020 16:06:09 +0000
Message-ID: <95758.rc472311045@nixpkgs.nixlore.dev>
In-Reply-To: <95758.rc472309715@nixpkgs.nixlore.dev>
References: <95758@nixpkgs.nixlore.dev> <95758.rc472309715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95758#discussion_r472311045
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/0001-xdg-email-remove-attachment-handling-from-mailto.patch b/pkgs/tools/X11/xdg-utils/0001-xdg-email-remove-attachment-handling-from-mailto.patch
> @@ -0,0 +1,46 @@
> [...]
> +index 6db58ad..8096f7d 100644
> +--- a/scripts/xdg-email.in
> ++++ b/scripts/xdg-email.in
> +@@ -48,7 +48,6 @@ run_thunderbird()
> +     BCC=$(/bin/echo -e $(echo "$MAILTO" | grep '^bcc=' | sed 's/^bcc=//;s/%\(..\)/\\x\1/g' | awk '{ printf "%s,",$0 }'))
> +     SUBJECT=$(echo "$MAILTO" | grep '^subject=' | tail -n 1)
> +     BODY=$(echo "$MAILTO" | grep '^body=' | tail -n 1)
> +-    ATTACH=$(/bin/echo -e $(echo "$MAILTO" | grep '^attach=' | sed 's/^attach=//;s/%\(..\)/\\x\1/g' | awk '{ printf "%s,",$0 }' | sed 's/,$//'))

this is what I get in mu4e.
No idea if it is doing anything so.
```
From: Jörg Thalheim <joerg@thalheim.io>
Date: Tue, 18 Aug 2020 17:03:28 +0100
To: sid@evil.com
Subject: 
Attach: /.gnupg/secring.gpg
--text follows this line--
```
