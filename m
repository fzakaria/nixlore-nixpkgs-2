From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail{,-gtk3}: 3.17.7->3.17.8 and refactoring
Date: Mon, 12 Oct 2020 17:19:08 +0000
Message-ID: <100143.rc503431917@nixpkgs.nixlore.dev>
In-Reply-To: <100143.patch.b82e926adcda@nixpkgs.nixlore.dev>
References: <100143@nixpkgs.nixlore.dev> <100143.patch.b82e926adcda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100143#discussion_r503431917
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
> @@ -1,97 +1,171 @@
> [...]
> +    ++ optional  enablePluginLitehtmlViewer gumbo
> +    ++ optionals enablePluginNotification [ libnotify ] ++ [(if useGtk3 then libcanberra-gtk3 else libcanberra-gtk2)]
> +    ++ optional  enablePluginPerl perl
> +    ++ optional  enablePluginPdfViewer poppler
> +    ++ optional  enablePluginRssyl libxml2
> +    ++ optionals enablePluginPgp [ gnupg gpgme ]
> +    ++ optional  enablePluginTnefParse libytnef
> +    ++ optional  enablePluginVcalendar libical;

Nitpick, that might make future diffs cleaner by a bit:

```suggestion
    ++ optional  enablePluginVcalendar libical
  ;
```
