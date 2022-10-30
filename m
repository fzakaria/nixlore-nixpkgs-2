From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox-syncserver: fix setup failure due to duplicate key
Date: Sun, 30 Oct 2022 20:37:29 +0000
Message-ID: <198706.r1161188533@nixpkgs.nixlore.dev>
In-Reply-To: <198706@nixpkgs.nixlore.dev>
References: <198706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198706#pullrequestreview-1161188533
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in which circumstances does the script fail? ideally we'd want the setup script to run only once *at all*, on the first service start after `singleNode.enable` was set. any further changes to the database made by the user should not be reset blindly, those could well have been meaningful.
