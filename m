From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at 41.5.0.18815
Date: Sat, 29 May 2021 01:05:34 +0000
Message-ID: <122796.rc641868377@nixpkgs.nixlore.dev>
In-Reply-To: <122796.rc637464516@nixpkgs.nixlore.dev>
References: <122796@nixpkgs.nixlore.dev> <122796.rc637464516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122796#discussion_r641868377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "webex";
> +  version = "41.5.0.18815";
> +
> +  src = fetchurl {
> +    # Official link: https://binaries.webex.com/WebexDesktop-Ubuntu-Official-Package/Webex.deb
> +    # New versions get uploaded to same link, so lock url for this version in archive.org
> +    url = "https://archive.org/download/webexhttpsbinaries.webex.comwebexdesktop-ubuntu-official-packagewebex.deb/Webex.deb";

```suggestion
    url = "https://web.archive.org/web/20210529010325/https://binaries.webex.com/WebexDesktop-Ubuntu-Official-Package/Webex.deb";
```

I think the link should be this. We are uploading links to web.archive.org, not archive.org.
