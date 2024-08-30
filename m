From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Support fileSystems.<name>.depends with fstab-generator
Date: Fri, 30 Aug 2024 18:57:20 +0000
Message-ID: <233707.c2322160656@nixpkgs.nixlore.dev>
In-Reply-To: <233707@nixpkgs.nixlore.dev>
References: <233707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233707#issuecomment-2322160656
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the value of the message depends on the assertion failing, and as written it doesn't protect against that being so.

@philiptaron No, that's not what's causing ofborg to fail. I apparently committed the assertion without testing that it works correctly. It should be `fs.overlay.upperdir`, not `fs.upperdir`. My bad. The message only depends on `fs.mountPoint`, which should always exist.
