From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: help needed packaging the new 2024 version of aws-workspaces
Date: Sat, 02 Sep 2023 14:49:48 +0000
Message-ID: <252954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252954
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an existing package, but I need help packaging the new, rewritten version. I am hoping that someone could provide some assistance.  I am having trouble with auto patchelf failing on libjbig.so.0. I added jbigkit to the build but it looks like I can't use libjbig.a in a manual patchelf command:

    patchelf --replace-needed libjbig.so.0 libjbig.so $out/bin/workspacesclient/dcv/libtiff.so.6

The error is:

error: auto-patchelf could not satisfy dependency libjbig.a wanted by /nix/store/b3qmd2g0a3d5p85kisznnyccv5l3420i-aws-workspaces-2023.0.4395/bin/workspacesclient/dcv/libtiff.so.6

I looked in the files for jbigkit and we don't have a .so file there. I'm not sure how to make this software work on the new version. I have my work in progress changes here: https://github.com/NixOS/nixpkgs/pull/251976

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252954
