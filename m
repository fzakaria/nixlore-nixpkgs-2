From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kleopatra: fix broken build
Date: Tue, 30 Aug 2022 14:25:46 +0000
Message-ID: <188974.rc958554184@nixpkgs.nixlore.dev>
In-Reply-To: <188974.patch.a4fda24f16d3@nixpkgs.nixlore.dev>
References: <188974@nixpkgs.nixlore.dev> <188974.patch.a4fda24f16d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188974#discussion_r958554184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kleopatra.nix b/pkgs/applications/kde/kleopatra.nix
> @@ -18,4 +18,11 @@ mkDerivation {
>      boost gpgme kcmutils kdbusaddons kiconthemes kitemmodels kmime
>      knotifications kwindowsystem kxmlgui libkleo kcrash
>    ];
> +
> +  patches = [

the attribute ordering in this file is weird. It should look like:

```nix
mkDerivation {
  pname = "kleopatra";

  patches = [
    (fetchpatch {
      url = "https://invent.kde.org/pim/kleopatra/-/commit/87d8b00d4b2286489d5fadc9cfa07f1d721cdfe3.patch";
      sha256 = "sha256-s1tXB7h0KtFwwZHx8rhpI0nLZmwhWAiraHEF3KzncMc=";
    })
  ];

  nativeBuildInputs = [ extra-cmake-modules kdoctools ];

  buildInputs = [
    boost gpgme kcmutils kdbusaddons kiconthemes kitemmodels kmime
    knotifications kwindowsystem kxmlgui libkleo kcrash
  ];

  meta = {
    homepage = "https://apps.kde.org/kleopatra/";
    description = "Certificate manager and unified crypto GUI";
    license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
    maintainers = kdepimTeam;
  };
}
```
