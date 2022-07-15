From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: reimplement secrets using ext_password_backend
Date: Fri, 15 Jul 2022 12:38:50 +0000
Message-ID: <180872.r1040238091@nixpkgs.nixlore.dev>
In-Reply-To: <180872@nixpkgs.nixlore.dev>
References: <180872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180872#pullrequestreview-1040238091
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while testing these changes we've run into problems. it seems like wpa_supplicant will provide the password from the external file only to the highest priority block for each entry, i.e. the default settings of `fallbackToWPA2` is completely broken.

this is currently not usable at all, and it looks a lot like an upstream bug :(
