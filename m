From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: allow systemd units to access /tmp/paperless
Date: Wed, 20 Sep 2023 17:30:14 +0000
Message-ID: <256323.r1636175269@nixpkgs.nixlore.dev>
In-Reply-To: <256323@nixpkgs.nixlore.dev>
References: <256323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256323#pullrequestreview-1636175269
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey, thanks for your contribution.

This is the wrong way to address this issue. Actually it shouldn't appear as the web service and task-queue are in the same systemd namespace and therefore share a private temp directory. One idea i have is that maybe the consumer also needs to be in the group.

Also  I cannot reproduce that issue, for me normal uploading in the web interface works with 1.17.0 (same with the nixos test). Can you specify what not works?
