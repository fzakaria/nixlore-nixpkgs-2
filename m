From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird*: 91.11.0 -> 102.0
Date: Thu, 30 Jun 2022 08:58:22 +0000
Message-ID: <179510.rc910781849@nixpkgs.nixlore.dev>
In-Reply-To: <179510.patch.d5720b7be76f@nixpkgs.nixlore.dev>
References: <179510@nixpkgs.nixlore.dev> <179510.patch.d5720b7be76f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179510#discussion_r910781849
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
> @@ -16,6 +16,40 @@ rec {
> [...]
> +    };
> +  }).override {
> +    geolocationSupport = false;
> +    webrtcSupport = false;
> +
> +    pgoSupport = false; # console.warn: feeds: "downloadFeed: network connection unavailable"
> +  };
> +  thunderbird = (buildMozillaMach rec {

```suggestion
  thunderbird-102 = (buildMozillaMach rec {
```

So that it can be selected by version as well. The primary attribute `thunderbird` can then be an alias that we move when needed.
