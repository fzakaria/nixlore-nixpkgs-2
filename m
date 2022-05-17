From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Fix broken error suppression in setup script
Date: Tue, 17 May 2022 16:08:20 +0000
Message-ID: <171227.r975751119@nixpkgs.nixlore.dev>
In-Reply-To: <171227@nixpkgs.nixlore.dev>
References: <171227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171227#pullrequestreview-975751119
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

How often is this actually the case? Because apparently this wasn't a problem until now and with error surpression things can be missed more easily.
Also, have you checked how this behaves if enabling a single app fails? If it fails immediately it'd mean that all apps declared *after* the failing app wouldn't be touched at all which seems rather undesirable. So if we *really want* error surpression, we should run `app:enable` for each app IMHO. Do you agree?
