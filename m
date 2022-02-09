From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-x11: add 'latest' alias
Date: Wed, 09 Feb 2022 02:34:24 +0000
Message-ID: <158092.c1033282180@nixpkgs.nixlore.dev>
In-Reply-To: <158092@nixpkgs.nixlore.dev>
References: <158092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158092#issuecomment-1033282180
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be better to make it only pick the latest of stable/beta? IIRC there have been a few specific test versions for features that weren't intended for general usage and you probably wouldn't want `latest` to pick one of those even if it got added and had a higher version.

`if (versionOlder sources.beta sources.stable) then sources.stable else sources.beta`
