From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: enable support for experimental LXD UI
Date: Thu, 06 Jul 2023 13:39:11 +0000
Message-ID: <241314.c1623700945@nixpkgs.nixlore.dev>
In-Reply-To: <241314@nixpkgs.nixlore.dev>
References: <241314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241314#issuecomment-1623700945
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens that was my misunderstanding of a comment from @RaitoBezarius. I've now updated so that the ui package is represented through `passthru.ui`, which means we're back to being able to to override `virtualisation.lxd.ui.package` as before.

Only thing I had to change was dropping `lib.mkPackageOptionMD` -- I couldn't find a way for that helper to recognise `pkgs.lxd.ui`, but `mkOption` seems to work just fine.
