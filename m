From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a package for SoftMaker Office 2018
Date: Fri, 28 May 2021 14:28:13 +0000
Message-ID: <124592.c850458272@nixpkgs.nixlore.dev>
In-Reply-To: <124592@nixpkgs.nixlore.dev>
References: <124592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124592#issuecomment-850458272
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, I think that it's obvious that previous editions won't be updated anymore and thus the related packages won't need any maintenance effort once created.

This is not true. FreeOffice/SoftMaker Office builds are abstracted over (see `generic.nix`). If changes are required in the packaging for current versions of SoftMaker/FreeOffice (this has happened in the past), we need to add separate code paths in `generic.nix` for older and new versions (or need a separate version of `generic.nix` for older versions).

At any rate, if someone wants to use old versions of this proprietary software, I recommend them to use an override. When there is a wider need for older versions or if overriding doesn't work anymore due to changes in the derivation, I recommend people to add older versions to the [NUR](https://github.com/nix-community/NUR).
