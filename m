From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Tue, 28 Sep 2021 17:52:40 +0000
Message-ID: <138407.c929489668@nixpkgs.nixlore.dev>
In-Reply-To: <138407@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#issuecomment-929489668
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I agree with @cdepillabout concerns. If I interpret this right some of your changes, e.g. the `http-client` bump are meant to fix eval errors caused by the fact that our config file was relying on the latest hackage version. I am strongly in favor of preventing future update problems by putting those versions into `extra-packages`. Either manually when the eval errors come up or automatically with a smart regex or something.

2. Can we maybe limit the number of package versions (i.e. lines) in the frozen set? Maybe we only pin version for packages which are not broken (i.e. have `hydraPlatforms != []`)?

Otherwise I am in favor of merging this.
