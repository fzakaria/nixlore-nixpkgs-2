From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Firefox_shows_public_certificate_authorities_as_=E2=80=9Cno?= =?utf-8?q?t_recognized_by_Mozilla=E2=80=9D?=
Date: Tue, 08 Jun 2021 21:26:48 +0000
Message-ID: <126065.c857168329@nixpkgs.nixlore.dev>
In-Reply-To: <126065@nixpkgs.nixlore.dev>
References: <126065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126065#issuecomment-857168329
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see this mentioned here but it's currently not possible to install add-ons or to update them. This also includes the automatic update functionality.

Installing an add-on from AMO:
![image](https://user-images.githubusercontent.com/4971975/121259422-63da9200-c8b0-11eb-8560-d08d2f4f7811.png)

Running the auto-updater from about:addons top-right cogwheel tells me there are no updates.
However opening the browser console from the developer menu shows something like:
> 1623187372132	addons.update-checker	WARN	Request failed: https://versioncheck.addons.mozilla.org/update/VersionCheck.php?reqVersion=2&id=debug@ninja-cookie.com&version=0.6.3&maxAppVersion=*&status=userDisabled&appID={ec8030f7-c20a-464f-9b0e-13a3a9e97384}&appVersion=88.0.1&appOS=Linux&appABI=x86_64-gcc3&locale=en-US&currentAppVersion=88.0.1&updateType=97&compatMode=normal - [Exception... "Certificate issuer is not built-in."  nsresult: "0x80004004 (NS_ERROR_ABORT)"  location: "JS frame :: resource://gre/modules/CertUtils.jsm :: checkCert :: line 183"  data: no]

This is a critical security problem since plugins with vulnerabilities are not updateable without manual work to disable certificate verification. cc @NixOS/security-notifications 

@ajs124 committed a downstream ~~fix~~ workaround for this in our overlay (hope it's okay to share ;):
```nix
self: super: {
  firefox = super.firefox.override {
    nss = unstable.nss.override { useP11kit = false; };
  };
}
```
