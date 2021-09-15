From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Wed, 15 Sep 2021 15:37:00 +0000
Message-ID: <137601.c920130764@nixpkgs.nixlore.dev>
In-Reply-To: <137601@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#issuecomment-920130764
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are good suggestions -- it makes the patch larger (across files) but
at least it's more targeted.
Will apply & thank you.

Farid Zakaria

On Tue, Sep 14, 2021 at 10:28 PM Jörg Thalheim ***@***.***>
wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/development/libraries/glibc/nix-nss-open-files.patch
> <https://github.com/NixOS/nixpkgs/pull/137601#discussion_r708849362>:
>
> > @@ -0,0 +1,36 @@
> +diff --git a/nss/nss_files/files-XXX.c b/nss/nss_files/files-XXX.c
> +index 1db9e46127..6cef6b2f4e 100644
> +--- a/nss/nss_files/files-XXX.c
> ++++ b/nss/nss_files/files-XXX.c
> +@@ -40,6 +40,7 @@
> + #define ENTNAME_r	CONCAT(ENTNAME,_r)
> +
> + #define DATAFILE	"/etc/" DATABASE
> ++#define NIX_DATAFILE "NIX_etc_" DATABASE
>
> I am not so sure if it is a good idea to do this for all entries yet.
> Maybe we should start with /etc/protocols and /etc/services and than
> expand on demand. So I would propose to define NIX_DATAFILE in those
> files in uppercase and than do an ifdef NIX_DATAFILE in internal_setent.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/137601#pullrequestreview-754676239>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAETXDQGDBGZSCI2FYCFCTLUCAVIZANCNFSM5D4YKHAA>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
>
