From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail{,-gtk3}: 3.17.7->3.17.8 and refactoring
Date: Mon, 12 Oct 2020 17:19:38 +0000
Message-ID: <100143.rc503432153@nixpkgs.nixlore.dev>
In-Reply-To: <100143.patch.b82e926adcda@nixpkgs.nixlore.dev>
References: <100143@nixpkgs.nixlore.dev> <100143.patch.b82e926adcda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100143#discussion_r503432153
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
> @@ -1,97 +1,171 @@
> [...]
> +    ++ optionals (!enablePluginPgp)
> +      [ "--disable-pgpcore-plugin" "--disable-pgpmime-plugin" "--disable-pgpinline-plugin" ]
> +    ++ optional  (!enablePluginRssyl) "--disable-rssyl-plugin"
> +    ++ optional  (!enablePluginSmime) "--disable-smime-plugin"
> +    ++ optional  (!enablePluginSpamassassin) "--disable-spamassassin-plugin"
> +    ++ optional  (!enablePluginSpamReport) "--disable-spam_report-plugin"
> +    ++ optional  (!enablePluginTnefParse) "--disable-tnef_parse-plugin"
> +    ++ optional  (!enablePluginVcalendar) "--disable-vcalendar-plugin";

```suggestion
    ++ optional  (!enablePluginVcalendar) "--disable-vcalendar-plugin"
  ;
```
