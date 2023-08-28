From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-workspaces: 4.6.0.4187 -> 2023.0.4395
Date: Mon, 28 Aug 2023 15:24:09 +0000
Message-ID: <251976.c1695894388@nixpkgs.nixlore.dev>
In-Reply-To: <251976@nixpkgs.nixlore.dev>
References: <251976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251976#issuecomment-1695894388
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could use help on this PR.  I am having trouble with auto patchelf failing on libjbig.so.0. I added jbigkit to the build but it looks like I can't use libjbig.a in a manual patchelf command:

    patchelf --replace-needed libjbig.so.0 libjbig.so $out/bin/workspacesclient/dcv/libtiff.so.6

The error is:

error: auto-patchelf could not satisfy dependency libjbig.a wanted by /nix/store/b3qmd2g0a3d5p85kisznnyccv5l3420i-aws-workspaces-2023.0.4395/bin/workspacesclient/dcv/libtiff.so.6

I looked in the files for jbigkit and we don't have a .so file there. It doesn't work with the libjbig.a file that is present. I'm not sure how to make this software work on the new version.
